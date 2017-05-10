--
--
--

import qualified Data.Set as Set
import qualified Data.Map as Map
import JavaishUtils
import JavaishTokenizer
import JavaishParser

-- symbol table
type SymbolTable = Map.Map Ident TypeOnly
type MethodTable = Map.Map Ident ( TypeOnly, [ TypeOnly ] ) -- name to ( return type, arg types )
type ClassTable  = Map.Map Ident ( SymbolTable, MethodTable )

class_info :: Program -> ClassTable
class_info( Program ( MClass main_name _ _ _ ) classes _ ) =
    foldl helper getting_started classes
    where
        getting_started = Map.singleton main_name ( Map.empty, Map.empty )
        helper :: ClassTable -> ClassDecl -> ClassTable
        helper cinfos ( ClassDecl name _ fields methoddecls _ ) =
            Map.insert name ( symbol_table, method_table ) cinfos
            where
                symbol_table = foldl helper2 Map.empty fields
                helper2 :: SymbolTable -> ( Type, Ident ) -> SymbolTable
                helper2 table ( Type ty _, id ) = Map.insert id ty table
                method_table = foldl helper3 Map.empty methoddecls
                helper3 :: MethodTable -> MethodDecl -> MethodTable
                helper3 table ( MethodDecl ( Type ty _ ) id args _ _ _ _ ) = 
                    Map.insert id ( ty, args_types ) table
                    where
                        args_types = foldl helper4 [] args
                        helper4 :: [TypeOnly] -> ( Type, Ident ) -> [TypeOnly]
                        helper4 l ( Type ty _, _ ) = [ty] ++ l

typecheck_prog :: ClassTable -> Program -> Bool
typecheck_prog cinfo ( Program m classes p ) =
  typecheck_main cinfo m && all ( typecheck_classdecl cinfo ) classes

typecheck_main :: ClassTable -> MainClass -> Bool
typecheck_main cinfo ( MClass name args stmt p ) =
  typecheck_stmt name cinfo {- FIXME: -} Map.empty stmt

typecheck_classdecl :: ClassTable -> ClassDecl -> Bool
typecheck_classdecl cinfo ( ClassDecl name extends vdecls methods p ) =
  all ( typecheck_mdecl name cinfo ) methods

typecheck_mdecl :: Ident -> ClassTable -> MethodDecl -> Bool
typecheck_mdecl cname cinfo ( MethodDecl ( Type rType pt ) name formals locals body rExp p ) =
  case typecheck_exp cname cinfo mvars rExp of
    Just rExpType -> body_check && rType == rExpType
    Nothing -> False
  where
    body_check = all ( typecheck_stmt cname cinfo mvars ) body
    mvars = foldl ( \m ( Type ty _, id ) -> Map.insert id ty m ) fields ( formals ++ locals )
    Just ( fields, _ ) = Map.lookup cname cinfo

typecheck_stmt :: Ident -> ClassTable -> SymbolTable -> Statement -> Bool
typecheck_stmt class_name cinfo mvars ( Stmt stmt p ) = case stmt of
  ( SList stmts ) -> all typecheck_stmt_lcl stmts
  ( SIfElse e st se ) ->
    case typecheck_exp_lcl e of
      Just( TypeBoolean ) -> all typecheck_stmt_lcl [ st, se ]
      _ -> False
  ( SWhile e body ) ->
    case typecheck_exp_lcl e of
      Just( TypeBoolean ) -> typecheck_stmt_lcl body
      _ -> False
  ( SPrint e ) ->
    case typecheck_exp_lcl e of
      Just _ -> True
      _ -> False
  ( SAssign lhs rhs ) ->
    case ( lhst, rhst ) of
      ( Just _, Just _ ) -> True
      _ -> False
    where
        -- lhst is necessary to make sure statements use only variables previously declared
        -- lhst = typecheck_exp_lcl ( Exp ( ExpIdent lhs ) p ) 
        lhst = Just p
        rhst = typecheck_exp_lcl rhs
  ( SArrayAssign lhs idx rhs ) ->
    case ( typecheck_exp_lcl idx, typecheck_exp_lcl rhs ) of
      ( Just TypeInt, Just _ ) -> True
      _ -> False
  ( StatementError ) -> False
  where
    typecheck_stmt_lcl = typecheck_stmt class_name cinfo mvars
    typecheck_exp_lcl  = typecheck_exp class_name cinfo mvars

typecheck_exp :: Ident -> ClassTable -> SymbolTable -> Exp -> Maybe TypeOnly
typecheck_exp class_name cinfo mvars ( Exp exp p ) = case exp of
  ( ExpBool _ ) -> Just( TypeBoolean )
  ( ExpInt _ )  -> Just( TypeInt )
  ( ExpNewInt e ) ->
    case typecheck_exp_lcl e of
      Just TypeInt -> Just( TypeIntArray )
      _ -> Nothing
  ( ExpArray e1 e2 ) ->
    case typecheck_exp_lcl e1 of
      Just TypeIntArray ->
        case typecheck_exp_lcl e2 of
          Just TypeInt -> Just( TypeInt )
          _ -> Nothing
      _ -> Nothing
  ( ExpNot e ) ->
    case typecheck_exp_lcl e of
      Just TypeBoolean -> Just( TypeBoolean )
      _ -> Nothing
  ( ExpOp e1 c e2 ) ->
    case ( t1, t2 ) of
      ( Just TypeInt, Just TypeInt ) ->
        if elem c "+-/*" then
          Just TypeInt
        else
          Nothing
      ( Just TypeBoolean, Just TypeBoolean ) ->
        if elem c "&" then
          Just TypeBoolean
        else
          Nothing
      _ -> Nothing
    where
      t1 = typecheck_exp_lcl e1
      t2 = typecheck_exp_lcl e2
  ( ExpNewIdent cname ) ->
    if Map.member cname cinfo then
      Just( TypeIdent cname )
    else
      Nothing
  ( ExpComOp e1 c e2 ) ->
    do
      jt1 <- typecheck_exp_lcl e1
      jt2 <- typecheck_exp_lcl e2
      -- putStrLn "foo"
      case ( jt1, jt2 ) of
           ( TypeInt, TypeInt ) ->
             if elem c "<=" then
               Just TypeBoolean
             else
               Nothing
           _ ->
             if jt1 == jt2 && elem c "=" then
               Just TypeBoolean
             else
               Nothing
  ( ExpFCall obj m ps ) -> 
    do
        ct <- typecheck_exp_lcl obj -- class type
        case ct of
            ( TypeIdent cname ) ->
                do
                    ci <- Map.lookup cname cinfo -- class info
                    case ci of
                        ( _, method_table ) ->
                            if valid_mname && ( ps_match type_args ps ) then
                                Just ( ret_type )
                            else
                                Nothing
                            where
                                valid_mname = Map.member m method_table
                                Just ( ret_type, type_args ) = Map.lookup m method_table
                                ps_match :: [TypeOnly] -> [Exp] -> Bool
                                ps_match _ [] = True
                                ps_match ( ty : tr ) ( e : er ) = 
                                    if typecheck_exp_lcl e == Just ( ty ) then
                                        ps_match tr er
                                    else
                                        False
            _ -> Nothing
  ( ExpIdent v ) -> Map.lookup v mvars
  ( ExpThis ) -> Just( TypeIdent class_name )
  ( ExpLength e ) -> 
      if typecheck_exp_lcl e == ( Just TypeIntArray ) then
          Just( TypeInt )
      else
          Nothing
  ( ExpError ) -> Nothing
  where
    typecheck_exp_lcl = typecheck_exp class_name cinfo mvars

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens ) ( AlexPn 1 1 1 )
  if typecheck_prog ( class_info parseTree ) parseTree then
    putStrLn "TypeCheck OK!!!"
  else
    putStrLn "TypeCheck Failed"
