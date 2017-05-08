--
--
--

import qualified Data.Map as Map
import qualified Data.Set as Set
import JavaishUtils
import JavaishTokenizer
import JavaishParser

-- map names of variables to types of variables
type SymbolTable = Map.Map Ident Type
type ClassTable = Map.Map Ident SymbolTable

class_info :: Program -> ClassTable
class_info ( Program ( MClass main_name _ _ _ ) classes _ ) =
    foldl class_table init classes
    where
        init = Map.singleton main_name Map.empty
        class_table :: ClassTable -> ClassDecl -> ClassTable
        class_table cmap ( ClassDecl name _ fields _ _ ) = 
            Map.insert name stable cmap
            where
                stable = foldl symbol_table Map.empty fields
                symbol_table :: SymbolTable -> ( Type, Ident ) -> SymbolTable
                symbol_table table ( ty, id ) = Map.insert id ty table

typecheck_prog :: ClassTable -> Program -> Bool
typecheck_prog cinfo ( Program m classes p ) =
  typecheck_main cinfo m && all ( typecheck_classdecl cinfo ) classes

typecheck_main :: ClassTable -> MainClass -> Bool
typecheck_main cinfo ( MClass name args stmt p ) =
  typecheck_stmt cinfo stmt

typecheck_classdecl :: ClassTable -> ClassDecl -> Bool
typecheck_classdecl cinfo ( ClassDecl name extends vdecls methods p ) =
  all ( typecheck_mdecl cinfo ) methods

typecheck_mdecl :: ClassTable -> MethodDecl -> Bool
typecheck_mdecl cinfo ( MethodDecl ( Type rType pt ) name formals locals body rExp p ) =
  case typecheck_exp cinfo rExp of
    Just rExpType -> ( all ( typecheck_stmt cinfo ) body ) && rType == rExpType
    Nothing -> False

typecheck_stmt :: ClassTable -> Statement -> Bool
typecheck_stmt cinfo ( Stmt stmt p ) = case stmt of
  ( SList stmts ) -> all ( typecheck_stmt cinfo ) stmts
  ( SIfElse e st se ) ->
    case typecheck_exp cinfo e of
      Just( TypeBoolean ) -> all ( typecheck_stmt cinfo ) [ st, se ]
      _ -> False
  ( SWhile e body ) ->
    case typecheck_exp cinfo e of
      Just( TypeBoolean ) -> typecheck_stmt cinfo body
      _ -> False
  ( SPrint e ) ->
    case typecheck_exp cinfo e of
      Just _ -> True
      _ -> False
  ( SAssign lhs rhs ) ->
    case typecheck_exp cinfo rhs of
      Just _ -> True
      _ -> False
  ( SArrayAssign lhs idx rhs ) ->
    case ( typecheck_exp cinfo idx, typecheck_exp cinfo rhs ) of
      ( Just TypeInt, Just _ ) -> True
      _ -> False
  ( StatementError ) -> False

typecheck_exp :: ClassTable -> Exp -> Maybe TypeOnly
typecheck_exp cinfo ( Exp exp p ) = case exp of
  ( ExpBool _ ) -> Just( TypeBoolean )
  ( ExpInt _ )  -> Just( TypeInt )
  ( ExpNewInt e ) ->
    case typecheck_exp cinfo e of
      Just TypeInt -> Just( TypeIntArray )
      _ -> Nothing
  ( ExpArray e1 e2 ) ->
    case typecheck_exp cinfo e1 of
      Just TypeIntArray ->
        case typecheck_exp cinfo e2 of
          Just TypeInt -> Just( TypeInt )
          _ -> Nothing
      _ -> Nothing
  ( ExpNot e ) ->
    case typecheck_exp cinfo e of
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
      t1 = typecheck_exp cinfo e1
      t2 = typecheck_exp cinfo e2
  ( ExpNewIdent cname ) -> 
      if Map.member cname cinfo then
          Just ( TypeIdent cname )
      else
          Nothing
  ( ExpComOp e1 c e2 ) -> 
      do
          jt1 <- typecheck_exp cinfo e1
          jt2 <- typecheck_exp cinfo e2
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
  ( ExpIdent v ) -> Nothing
  ( ExpExp e ) -> Nothing
  ( ExpThis ) -> Nothing
  ( ExpLength e ) -> Nothing
  ( ExpError ) -> Nothing

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens ) ( AlexPn 1 1 1 )
  if typecheck_prog ( class_info parseTree ) parseTree then
    putStrLn "TypeCheck OK!!!"
  else
    putStrLn "TypeCheck Failed"
