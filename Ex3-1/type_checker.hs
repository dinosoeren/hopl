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
type MethodTable = Map.Map Ident ( TypeOnly, [ TypeOnly ] )
type ClassTable  = Map.Map Ident ( SymbolTable, MethodTable )

class_info :: Program -> ClassTable
class_info( Program ( MClass main_name _ _ _ ) classes _ ) =
  foldl helper getting_started classes
  where
    getting_started = Map.singleton main_name Map.empty
    helper :: ClassTable -> ClassDecl -> ClassTable
    helper cinfos ( ClassDecl name _ fields _ _ ) =
      Map.insert name class_decl cinfos
      where
        helper2 :: SymbolTable -> ( Type, Ident ) -> SymbolTable
        helper2 table ( Type ty _, id ) = Map.insert id ty table
        class_decl = foldl helper2 Map.empty fields

typecheck_prog :: ClassTable -> Program -> Bool
typecheck_prog cinfo ( Program m classes p ) =
  typecheck_main cinfo m && all ( typecheck_classdecl cinfo ) classes

typecheck_main :: ClassTable -> MainClass -> Bool
typecheck_main cinfo ( MClass name args stmt p ) =
  typecheck_stmt cinfo {- FIXME: -}Map.empty stmt

typecheck_classdecl :: ClassTable -> ClassDecl -> Bool
typecheck_classdecl cinfo ( ClassDecl name extends vdecls methods p ) =
  all ( typecheck_mdecl cinfo ) methods

typecheck_mdecl :: ClassTable -> MethodDecl -> Bool
typecheck_mdecl cinfo ( MethodDecl ( Type rType pt ) name formals locals body rExp p ) =
  case typecheck_exp cinfo lmap rExp of
    Just rExpType -> body_check && rType == rExpType
    Nothing -> False
  where
    body_check = all ( typecheck_stmt cinfo lmap ) body
    lmap = foldl ( \m ( Type ty _, id ) -> Map.insert id ty m ) Map.empty ( formals ++ locals )

typecheck_stmt :: ClassTable -> SymbolTable -> Statement -> Bool
typecheck_stmt cinfo lmap ( Stmt stmt p ) = case stmt of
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
    case typecheck_exp_lcl rhs of
      Just _ -> True
      _ -> False
  ( SArrayAssign lhs idx rhs ) ->
    case ( typecheck_exp_lcl idx, typecheck_exp_lcl rhs ) of
      ( Just TypeInt, Just _ ) -> True
      _ -> False
  ( StatementError ) -> False
  where
    typecheck_stmt_lcl = typecheck_stmt cinfo lmap
    typecheck_exp_lcl  = typecheck_exp  cinfo lmap

typecheck_exp :: ClassTable -> SymbolTable -> Exp -> Maybe TypeOnly
typecheck_exp cinfo lmap ( Exp exp p ) = case exp of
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
  ( ExpFCall obj m ps ) -> Nothing
  ( ExpIdent v ) -> Map.lookup v lmap
  ( ExpThis ) -> Nothing
  ( ExpLength e ) -> Nothing
  ( ExpError ) -> Nothing
  where
    typecheck_exp_lcl  = typecheck_exp  cinfo lmap

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens ) ( AlexPn 1 1 1 )
  if typecheck_prog ( class_info parseTree ) parseTree then
    putStrLn "TypeCheck OK!!!"
  else
    putStrLn "TypeCheck Failed"
