--
--
--

import qualified Data.Set as Set
import JavaishUtils
import JavaishTokenizer
import JavaishParser

class_names :: Program -> Set.Set String
class_names p =
  Set.insert "Unimplemented" Set.empty

typecheck_prog :: Set.Set String -> Program -> Bool
typecheck_prog cnames ( Program m classes p ) =
  typecheck_main cnames m && all ( typecheck_classdecl cnames ) classes

typecheck_main :: Set.Set String -> MainClass -> Bool
typecheck_main cnames ( MClass name args stmt p ) =
  typecheck_stmt cnames stmt

typecheck_classdecl :: Set.Set String -> ClassDecl -> Bool
typecheck_classdecl cnames ( ClassDecl name extends vdecls methods p ) =
  all ( typecheck_mdecl cnames ) methods

typecheck_mdecl :: Set.Set String -> MethodDecl -> Bool
typecheck_mdecl cnames ( MethodDecl ( Type rType pt ) name formals locals body rExp p ) =
  case typecheck_exp cnames rExp of
    Just rExpType -> ( all ( typecheck_stmt cnames ) body ) && rType == rExpType
    Nothing -> False

typecheck_stmt :: Set.Set String -> Statement -> Bool
typecheck_stmt cnames ( Stmt stmt p ) = case stmt of
  ( SList stmts ) -> all ( typecheck_stmt cnames ) stmts
  ( SIfElse e st se ) ->
    case typecheck_exp cnames e of
      Just( TypeBoolean ) -> all ( typecheck_stmt cnames ) [ st, se ]
      _ -> False
  ( SWhile e body ) ->
    case typecheck_exp cnames e of
      Just( TypeBoolean ) -> typecheck_stmt cnames body
      _ -> False
  ( SPrint e ) ->
    case typecheck_exp cnames e of
      Just _ -> True
      _ -> False
  ( SAssign lhs rhs ) ->
    case typecheck_exp cnames rhs of
      Just _ -> True
      _ -> False
  ( SArrayAssign lhs idx rhs ) ->
    case ( typecheck_exp cnames idx, typecheck_exp cnames rhs ) of
      ( Just TypeInt, Just _ ) -> True
      _ -> False
  ( StatementError ) -> False

typecheck_exp :: Set.Set String -> Exp -> Maybe TypeOnly
typecheck_exp cnames ( Exp exp p ) = case exp of
  ( ExpBool _ ) -> Just( TypeBoolean )
  ( ExpInt _ )  -> Just( TypeInt )
  ( ExpNewInt e ) ->
    case typecheck_exp cnames e of
      Just TypeInt -> Just( TypeIntArray )
      _ -> Nothing
  ( ExpArray e1 e2 ) ->
    case typecheck_exp cnames e1 of
      Just TypeIntArray ->
        case typecheck_exp cnames e2 of
          Just TypeInt -> Just( TypeInt )
          _ -> Nothing
      _ -> Nothing
  ( ExpNot e ) ->
    case typecheck_exp cnames e of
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
      t1 = typecheck_exp cnames e1
      t2 = typecheck_exp cnames e2
  ( ExpNewIdent cname ) -> Just( TypeIdent "Unimplemented" )
  ( ExpComOp e1 c e2 ) -> 
    case ( t1, t2 ) of
      ( Just TypeInt, Just TypeInt ) ->
        if elem c "<=" then
          Just TypeBoolean
        else
          Nothing
      ( Just jt1, Just jt2 ) ->
        if jt1 == jt2 && elem c "=" then
          Just TypeBoolean
        else
          Nothing
      _ -> Nothing
    where
      t1 = typecheck_exp cnames e1
      t2 = typecheck_exp cnames e2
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
  if typecheck_prog ( class_names parseTree ) parseTree then
    putStrLn "TypeCheck OK!!!"
  else
    putStrLn "TypeCheck Failed"
