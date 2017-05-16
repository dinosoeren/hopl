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
data InterpState = InterpState { nextObjId :: Int }
    deriving( Show )

-- table that maps field names to values
type FieldValueTable = Map.Map Ident Value
type ObjId = Int

-- key: class names
-- value: list of fields for that class, with default values
type ClassTable = Map.Map Ident [ ( Ident, Value ) ]

data Value
  = VInt Int
  | VFloat Float
  | VString String
  -- 1st param: object identity
  -- 2nd param: class name
  -- 3rd param: field values
  | VObj Maybe( ObjId Ident FieldValueTable )
  | VBool Bool
  | VArray Int [ Value ]
  deriving( Show, Eq )

interp_exp :: InterpState -> SymbolTable -> Exp -> ( Value, InterpState )
interp_exp prevState table ( Exp e p ) =
    let nochange v = ( v, prevState ) in
    let interp_exp_simp = interp_exp prevState table in
        case e of
            ExpOp eL op eR -> 
                case ( vL, vR ) of
                    ( VInt iL, VInt iR ) ->
                        case op of
                            '+' -> nochange( VInt ( iL + iR ) )
                            '-' -> nochange( VInt ( iL - iR ) )
                            '*' -> nochange( VInt ( iL * iR ) )
                            '/' -> nochange( VInt ( iL `div` iR ) )
                where
                    (vL, _) = interp_exp_simp eL
                    (vR, _) = interp_exp_simp eR
            ExpComOp eL op eR -> 
                case ( vL, vR ) of
                    ( VInt iL, VInt iR ) -> 
                        case op of
                            '<' -> nochange( VBool ( iL < iR ) )
                            '=' -> nochange( VBool ( iL == iR ) )
                    _ -> nochange( VBool False ) -- TODO: This is wrong!! Unimplemented.
                where
                    (vL, _) = interp_exp_simp eL
                    (vR, _) = interp_exp_simp eR
            ExpArray arr idx -> 
                let [ ( VArray _ items, _ ), ( VInt i, _ ) ] = map ( interp_exp_simp ) [ arr, idx ] in
                    nochange( items !! i ) -- index i in haskell list items
            ExpFCall obj method actuals -> undefined
            ExpInt i -> nochange( VInt i )
            ExpNewInt length -> 
                let ( VInt len, _ ) = (interp_exp_simp length) in
                    nochange( VArray len ( replicate len ( VInt 0 ) ) )
            ExpBool b -> nochange( VBool b )
            ExpIdent v -> 
                case Map.lookup v table of
                    Just val -> nochange( val )
                    Nothing -> undefined
            ExpNewIdent cname -> 
                let id = nextObjId prevState in
                let obj = VObj id cname Map.empty in
                    ( obj, InterpState{ nextObjId=id+1 } )
            ExpThis -> undefined
            ExpNot e -> 
                let ( VBool b, _ ) = interp_exp_simp e in
                    nochange( VBool ( not b ) )
            ExpLength arr ->
                let ( VArray len list, _ ) = interp_exp_simp arr in
                    nochange( VInt len )
            ExpError -> undefined

e2e :: ExpOnly -> Exp
e2e e = Exp e ( AlexPn 1 1 1 )

e1 = ExpBool True
e2 = ExpBool False
e3 = ExpInt 42
e4 = ExpInt (-17)
e5 = ExpNot ( e2e e2 )
e6 = ExpOp ( e2e e3 ) '+' ( e2e e4 )
e7 = ExpOp ( e2e e3 ) '-' ( e2e e4 )
e8 = ExpOp ( e2e e3 ) '*' ( e2e e4 )
e9 = ExpOp ( e2e e3 ) '/' ( e2e e4 )
eA = ExpComOp ( e2e e3 ) '<' ( e2e e4 )
eB = ExpNewInt ( e2e (ExpInt 5) )
eC = ExpLength ( e2e eB )
eD = ExpArray ( e2e eB ) ( e2e (ExpInt 3) )

main = do
  forM_ [ e1, e2, e3, e4, e5, e6, e7, e8, e9, eA, eB, eC, eD ] $ \e -> do
    putStrLn( show( interp_exp ( InterpState {nextObjId=0} ) Map.empty ( e2e e ) ) )
