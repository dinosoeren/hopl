

--
--
--

import Data.IORef
import Control.Monad
import qualified Data.Set as Set
import qualified Data.Map as Map
import JavaishUtils
import JavaishTokenizer
import JavaishParser

-- table that maps names (variables, fields, formals, etc) to values
type SymbolTable = Map.Map Ident Value

-- definition of an object
--  - class name
--  - reference to field table
--  - (the whole thing wrapped in Maybe, because of Hoare's Billion Dollar Mistake)
data ObjInfo = OI( Maybe ( Ident, ObjInfo, IORef SymbolTable ) )
  deriving( Eq )

instance Show ObjInfo where
  show ( OI Nothing ) = "null"
  show ( OI( Just( cname, parent, fields ) ) ) = cname ++ "_obj" ++ " parent:" ++ (show parent) -- TODO: address?

nullObj = OI Nothing

-- table that maps method names (within a particular class) to:
--   - list of parameter names
--   - local variable table
--   - method body
--   - return expression
type MethodTable = Map.Map Ident ( [ Ident ], SymbolTable, [ Statement ], Exp )

-- key: class names
-- value:
--  - parent name
--  - field table
--  - method table
type ClassTable = Map.Map Ident ( Maybe Ident, SymbolTable, MethodTable )

data Value
  = VInt    Int
  | VFloat  Float
  | VString String
  | VObj    ObjInfo
  | VBool   Bool
  -- length of the array stored explicitly for performance
  | VArray  Int [ Value ]
  deriving( Eq, Show )

buildClassTable :: Program -> ClassTable
buildClassTable( Program ( MClass main_name _ _ _ ) classes _ ) =
  foldl analyzeClass main_class_table classes
  where
    main_class_table = Map.singleton main_name ( Nothing, Map.empty, Map.empty )
    analyzeClass :: ClassTable -> ClassDecl -> ClassTable
    analyzeClass cinfos ( ClassDecl name parent_name fields methods _ ) =
      Map.insert name ( pname, field_table, method_table ) cinfos
      where
        pname = if parent_name == "void" then Nothing else Just parent_name
        analyzeField :: SymbolTable -> ( Type, Ident ) -> SymbolTable
        analyzeField table ( Type ty _, id ) = Map.insert id ( defaultVal ty ) table
        field_table = foldl analyzeField Map.empty fields

        analyzeMethod :: MethodTable -> MethodDecl -> MethodTable
        analyzeMethod table ( MethodDecl _ name formals locals body retExp _ ) =
          Map.insert name ( formal_names, local_table, body, retExp ) table
          where
            formal_names = map snd formals
            local_table = foldl analyzeField Map.empty locals
        method_table = foldl analyzeMethod Map.empty methods

        defaultVal t = case t of
          TypeIntArray -> VArray 0 []
          TypeBoolean  -> VBool False
          TypeInt      -> VInt 0
          TypeIdent _  -> VObj nullObj

interpret :: ClassTable -> Program -> IO ()
interpret classes whole_program = do
  -- each frame of the call stack includes:
  --  - "this"'s class
  --  - "this"'s field table
  --  - local variable table for the current call
  -- callStack :: IORef [ ( Ident, IORef SymbolTable, SymbolTable ) ]
  callStack <- newIORef []

  let
    interp_prog :: Program -> IO ()
    interp_prog ( Program ( MClass name args body _ ) _ _ ) = do
        thisFields <- newIORef Map.empty
        -- TODO: add real args to local state
        writeIORef callStack [ ( VObj (OI (Just (name, OI Nothing, thisFields) ) ), Map.singleton args ( VString "" ) ) ]
        interp_stmt body

    interp_stmt :: Statement -> IO ()
    interp_stmt ( Stmt stmt p ) =
      case stmt of
        -- { <stmts> }
        SList stmts -> forM_ stmts interp_stmt

        -- if <test> then <thenStmt> else <elseStmt>
        SIfElse test thenStmt elseStmt -> do
            VBool testTrue <- interp_exp test
            if testTrue then
              interp_stmt thenStmt
            else
              interp_stmt elseStmt

        -- while( <test> ) { <body> }
        SWhile test body -> do
            VBool testTrue <- interp_exp test
            if testTrue then
              do interp_stmt body
                 interp_stmt ( Stmt stmt p )
            else
              return ()

        -- System.out.println( <toBePrinted> )
        SPrint toBePrinted -> do
            v <- interp_exp toBePrinted
            putStrLn $ show v

        -- <lhs> = <rhs>;
        SAssign lhs rhs -> do
            v <- interp_exp rhs
            ( ( VObj (OI (Just ( c, parent, fieldsRef ) ) ), locals ) : s ) <- readIORef callStack
            case Map.lookup lhs locals of
                Just _ ->
                    let locals' = Map.insert lhs v locals in
                    writeIORef callStack ( ( VObj (OI (Just ( c, parent, fieldsRef ) ) ), locals' ) : s )
                Nothing -> do
                    fields <- readIORef fieldsRef
                    let fields' = Map.insert lhs v fields
                    writeIORef fieldsRef fields'

        -- <lhs>[ <idx> ] = <rhs>;
        SArrayAssign lhs idx rhs -> do
            VInt i <- interp_exp idx
            v <- interp_exp rhs
            ( ( VObj (OI (Just ( c, parent, fieldsRef ) ) ), locals ) : s ) <- readIORef callStack
            case Map.lookup lhs locals of
                Just ( VArray length items ) ->
                    -- if i < 0 or i > length ...???? undefined
                    let ( left, _ : right ) = splitAt i items in
                    let new_items = left ++ ( v : right ) in
                    let locals' = Map.insert lhs ( VArray length new_items ) locals in
                    writeIORef callStack ( ( VObj (OI (Just ( c, parent, fieldsRef ) ) ), locals' ) : s )
                Nothing -> do
                    fields <- readIORef fieldsRef
                    let Just ( VArray length items ) = Map.lookup lhs fields
                    let ( left, _ : right ) = splitAt i items
                    let new_items = left ++ ( v : right )
                    let fields' = Map.insert lhs ( VArray length new_items ) fields
                    writeIORef fieldsRef fields'

        StatementError -> undefined

    interpret_statements :: [Statement] -> IO ()
    interpret_statements [] = do
      return ()
    interpret_statements (next : rest) = do
      interp_stmt next
      interpret_statements rest
      return ()

    build_params :: [Ident] -> [Exp] -> IO SymbolTable
    build_params [] [] = do
        return $ Map.empty
    build_params (first_ident : rest_idents) (first_param : rest_params) = do
        v <- interp_exp first_param
        somevariable <- (build_params rest_idents rest_params)
        return $ Map.insert first_ident v somevariable
    
    find_method :: Ident -> Ident -> ObjInfo -> ( [ Ident ], SymbolTable, [ Statement ], Exp )
    find_method cname mname ( OI Nothing ) = method
      where
        Just ( _, _, method_table ) = Map.lookup cname classes
        Just method = Map.lookup mname method_table
    find_method cname mname ( OI ( Just ( pname, grand_parent, fields ) ) ) =
      let Just ( _, _, method_table) = Map.lookup cname classes in
      case Map.lookup mname method_table of
            Nothing -> find_method pname mname grand_parent
            Just method -> method
        
    make_parent_from_name :: Maybe Ident -> IO ObjInfo
    make_parent_from_name Nothing = do
      return $ OI Nothing
    make_parent_from_name (Just name) = do
        VObj info <- create_obj name
        return info
    
    create_obj :: Ident -> IO Value
    create_obj cname = do
      let Just( parent_name, fields, _ ) = Map.lookup cname classes
      fieldTable <- newIORef fields
      parent <- make_parent_from_name parent_name
      return $ VObj $ OI $ Just( cname, parent, fieldTable )

    interp_exp :: Exp -> IO Value
    interp_exp ( Exp e p ) =
      case e of
        -- <eL> <op> <eR>
        ExpOp eL op eR -> do
            vL <- interp_exp eL
            vR <- interp_exp eR
            let
              result = case ( vL, op, vR ) of
                  ( VInt iL, '+', VInt iR ) -> VInt $ iL + iR
                  ( VInt iL, '-', VInt iR ) -> VInt $ iL - iR
                  ( VInt iL, '*', VInt iR ) -> VInt $ iL * iR
                  ( VInt iL, '/', VInt iR ) -> VInt $ quot iL iR
            return result

        -- <eL> <op> <eR>
        ExpComOp eL op eR -> do
            vL <- interp_exp eL
            vR <- interp_exp eR
            let
              result = case ( vL, op, vR ) of
                  ( VInt iL, '<', VInt iR ) -> VBool $ iL < iR
            return result

        -- <arr>[ <idx> ]
        ExpArray arr idx -> do
            VArray len items <- interp_exp arr
            VInt i           <- interp_exp idx
            return $ items !! i

        -- <obj>.<method>( <actuals> )
                -- <obj>.<method>( <actuals> )      
        
        ExpFCall obj method actuals -> do
            rest_stack <- readIORef callStack
            VObj ( OI ( Just ( cname, parent, fields ) ) ) <- interp_exp obj
            let ( params, locals, body, retexp ) = find_method cname method parent
            -- lookup method in method table to get list of names of params, table of locals, body (Statements), and return exp
            param_values <- (build_params params actuals)
            writeIORef callStack ( ( VObj ( OI ( Just ( cname, parent, fields ) ) ), Map.union locals param_values) : rest_stack )
            -- build a new stackframe for this call that puts actuals into locals table, put obj fields into fields,
            -- interpret the statements, then interpret the return expression, and the whole fcall evaluates to that.
            interpret_statements body
            result <- interp_exp retexp
            writeIORef callStack rest_stack
            return result
            -- <i>
        -- <i>
        ExpInt i -> return $ VInt i

        -- new int[ <length> ]
        ExpNewInt length -> do
            VInt num <- interp_exp length
            return( VArray num ( replicate num ( VInt 0 ) ) )

        -- <b>
        ExpBool b -> return $ VBool b

        -- <v>
        ExpIdent var -> do
            ( ( VObj (OI (Just ( _, _, thisFields ) ) ), locals ) : _ ) <- readIORef callStack
            case Map.lookup var locals of
                Just val -> return val
                Nothing -> do
                    fieldTable <- readIORef thisFields
                    let Just val = Map.lookup var fieldTable
                    return val

        -- new <cname>()
        ExpNewIdent cname -> do
            new_obj <- create_obj cname
            return new_obj

        -- "this"
        ExpThis -> do
            ( ( this, locals) : _ ) <- readIORef callStack
            return this

        -- !<e>
        ExpNot e -> do
            VBool b <- interp_exp e
            return $ VBool $ not b

        -- <arr>.length
        ExpLength arr -> do
            VArray len _ <- interp_exp arr
            return $ VInt len

        ExpError -> undefined

  interp_prog whole_program

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens ) ( AlexPn 1 1 1 )
  let classes = buildClassTable parseTree
  interpret classes parseTree
