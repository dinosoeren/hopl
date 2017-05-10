--
--
--

import Control.Monad
import qualified Data.Set as Set
import qualified Data.Map as Map
import JavaishUtils
import JavaishTokenizer
import JavaishParser

type SymbolTable = Map.Map Ident Value

data InterpState = InterpState{ nextObjId :: Int }
  deriving( Show )

-- table that maps field names to values
type FieldValueTable = Map.Map Ident Value
type ObjId = Int

-- key: class names
-- value: map of fields for that class to their default values
type ClassTable = Map.Map Ident FieldValueTable

data Value
  = VInt Int
  | VFloat Float
  | VString String
  -- 1st param: object identity
  -- 2nd param: class name
  -- 3rd param: field values
  | VObj ( Maybe( ObjId, Ident, FieldValueTable ) )
  | VBool Bool
  | VArray Int [ Value ]
  deriving( Show, Eq )

buildClassTable :: Program -> ClassTable
buildClassTable ( Program ( MClass main_name _ _ _ ) classes _ ) =
    foldl helper getting_started classes
    where
        getting_started = Map.singleton main_name Map.empty
        helper :: ClassTable -> ClassDecl -> ClassTable
        helper cinfos ( ClassDecl name _ fields _ _ ) =
            Map.insert name field_value_table cinfos
            where
                field_value_table = foldl helper2 Map.empty fields
                helper2 :: FieldValueTable -> ( Type, Ident ) -> FieldValueTable
                helper2 table ( Type ty _, id ) = 
                    Map.insert id (default_val ty) table
                    where
                        default_val :: TypeOnly -> Value
                        default_val ty =
                            case ty of
                                TypeIntArray -> VArray 0 []
                                TypeBoolean -> VBool False
                                TypeInt -> VInt 0
                                TypeIdent v -> VObj Nothing

interp_exp :: ClassTable -> InterpState -> SymbolTable -> Exp -> ( Value, InterpState )
interp_exp classes prevState table ( Exp e p ) =
  let nochange v = ( v, prevState ) in
  let interp_exp_simp = interp_exp classes prevState table in
  case e of
    ExpOp eL op eR ->
      let [ ( VInt iL, _ ), ( VInt iR, _ ) ] = map interp_exp_simp [ eL, eR ] in
        case op of
          '+' -> nochange( VInt $ iL + iR )
          '-' -> nochange( VInt $ iL - iR )
          '*' -> nochange( VInt $ iL * iR )
          '/' -> nochange( VInt $ quot iL iR )
    ExpComOp eL op eR ->
      let [ ( VInt iL, _ ), ( VInt iR, _ ) ] = map interp_exp_simp [ eL, eR ] in
        case op of
          '<' -> nochange( VBool $ iL < iR )
    ExpArray arr idx ->
      let ( VArray len items, _ ) = interp_exp_simp arr in
      let ( VInt i          , _ ) = interp_exp_simp idx in
        nochange( items !! i )
    ExpFCall obj method actuals -> undefined
    ExpInt i -> nochange( VInt i )
    ExpNewInt length ->
      nochange( VArray num ( replicate num ( VInt 0 ) ) )
      where ( VInt num, _ ) = interp_exp_simp length
    ExpBool b -> nochange( VBool b )
    ExpIdent v ->
      case Map.lookup v table of
        Just val -> nochange( val )
        Nothing -> undefined
    ExpNewIdent cname ->
      let id = nextObjId prevState in
      -- lookup the class in the class table and instantiate each field to produce a new fv table
      let Just ( fv_table ) = ( Map.lookup cname classes ) in
      let obj = VObj ( Just( id, cname, fv_table ) ) in
        ( obj, InterpState { nextObjId=id+1 } )
    ExpThis -> undefined
    ExpNot e ->
      let ( VBool b, _ ) = interp_exp_simp e in
        nochange( VBool $ not b )
    ExpLength arr ->
      let ( VArray len _, _ ) = interp_exp_simp arr in
        nochange( VInt len )
    ExpError -> undefined

dummyPsn = AlexPn 1 1 1
e2e :: ExpOnly -> Exp
e2e e = Exp e dummyPsn
t2t :: TypeOnly -> Type
t2t t = Type t dummyPsn

e1 = e2e $ ExpBool True
e2 = e2e $ ExpBool False
e3 = e2e $ ExpInt 42
e4 = e2e $ ExpInt (-17)
e5 = e2e $ ExpNot e2
e6 = e2e $ ExpOp e3 '+' e4
e7 = e2e $ ExpOp e3 '-' e4
e8 = e2e $ ExpOp e3 '*' e4
e9 = e2e $ ExpOp e3 '/' e4
eA = e2e $ ExpComOp e3 '<' e4
eB = e2e $ ExpNewInt e3
eC = e2e $ ExpLength eB
eD = e2e $ ExpInt 13
eE = e2e $ ExpArray eB eD
eF = e2e $ ExpNewIdent "Animal"
eG = e2e $ ExpNewIdent "Dog"
eH = e2e $ ExpNewIdent "Cat"

p1 =
  Program
    ( MClass "" "" ( Stmt ( SList [] ) dummyPsn ) dummyPsn )
    [ ClassDecl "Animal"
                "void"
                [ ( t2t TypeInt, "legs" ),
                  ( t2t TypeBoolean, "flies" ) ]
                []
                dummyPsn,
      ClassDecl "Dog"
                "Animal"
                [ ( t2t $ TypeIdent "Dog", "friend" ),
                  ( t2t TypeBoolean, "floppy_ears" ) ]
                []
                dummyPsn,
      ClassDecl "Cat"
                "Animal"
                [ ( t2t $ TypeIdent "Animal", "enemy" ),
                  ( t2t TypeInt, "lives" ) ]
                []
                dummyPsn
      ]
    dummyPsn

main = do
  let initState = InterpState{nextObjId=1}
  let classes = buildClassTable p1
  forM_ [ e1, e2, e3, e4, e5, e6, e7, e8, e9, eA, eB, eC, eD, eE, eF, eG, eH ] $ \e -> do
    putStrLn( show( interp_exp classes initState Map.empty e ) )
