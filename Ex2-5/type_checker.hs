--
--
--

import qualified Data.Set as Set
import JavaishUtils
import JavaishTokenizer
import JavaishParser

class_names :: Program -> Set.Set String
class_names ( Program ( MClass name _ _ ) class_decl_list ) =
    Set.insert name ( class_decl_list_to_set Set.empty ( classdecllist_to_classdecl_list class_decl_list ) )
    where
        class_decl_list_to_set :: Set.Set String -> [ ClassDecl ] -> Set.Set String
        class_decl_list_to_set s [] = s
        class_decl_list_to_set s (( ClassDecl name _ _ _ ) : l) = Set.insert name ( class_decl_list_to_set s l )

typecheck_prog :: Set.Set String -> Program -> Bool
typecheck_prog cnames ( Program m cl ) =
  typecheck_main cnames m && all ( typecheck_classdecl cnames ) classes
  where
    classes = classdecllist_to_classdecl_list cl

typecheck_main :: Set.Set String -> MainClass -> Bool
typecheck_main cnames ( MClass name args stmt ) =
  typecheck_stmt cnames stmt

typecheck_classdecl :: Set.Set String -> ClassDecl -> Bool
typecheck_classdecl cnames ( ClassDecl name extends vdecls mdecls ) =
  all ( typecheck_mdecl cnames ) methods
  where
    methods = methdecllist_to_methdecl_list mdecls

typecheck_mdecl :: Set.Set String -> MethodDecl -> Bool
typecheck_mdecl cnames ( MethodDecl rType name formals locals body rExp ) =
  case typecheck_exp cnames rExp of
    Just rExpType -> ( all ( typecheck_stmt cnames ) stmts ) && rType == rExpType
    Nothing -> False
  where stmts = statementlist_to_statement_list body

typecheck_stmt :: Set.Set String -> Statement -> Bool
typecheck_stmt cnames stmt = case stmt of
  ( Statement s ) -> False
  ( SList ss ) -> all ( typecheck_stmt cnames ) stmts
    where stmts = statementlist_to_statement_list ss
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
  ( SEqual lhs rhs ) ->
    case typecheck_exp cnames rhs of
      Just _ -> True
      _ -> False
  ( SArrayEqual lhs idx rhs ) ->
    case ( typecheck_exp cnames idx, typecheck_exp cnames rhs ) of
      ( Just TypeInt, Just _ ) -> True
      _ -> False
  ( StatementError ) -> False

typecheck_exp :: Set.Set String -> Exp -> Maybe Type
typecheck_exp cnames exp = case exp of
  ( ExpBool _ ) -> Just( TypeBoolean )
  ( ExpInt _ )  -> Just( TypeInt )
  ( Exp _ )     -> Just( TypeIdent "String" )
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
    where
      t1 = typecheck_exp cnames e1
      t2 = typecheck_exp cnames e2
  ( ExpNewIdent cname ) ->
      if ( Set.member cname cnames ) == True then 
          Just( TypeIdent cname )
      else
          Nothing
  ( ExpComOp e1 c e2 ) -> Nothing
  ( ExpFCall obj m ps ) -> Nothing
  ( ExpIdent v ) -> Nothing
  ( ExpExp e ) -> Nothing
  ( ExpThis ) -> Nothing
  ( ExpLength e ) -> Nothing
  ( ExpError ) -> Nothing

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens )
  if typecheck_prog ( class_names parseTree ) parseTree then
    putStrLn "TypeCheck OK!!!"
  else
    putStrLn "TypeCheck Failed"
