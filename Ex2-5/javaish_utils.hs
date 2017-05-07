module JavaishUtils where

data Token =
  TLeftBrace |
  TRightBrace |
  TComma |
  TLeftBrack |
  TRightBrack |
  TClass |
  TPublic |
  TString |
  TStatic |
  TVoid |
  TMain |
  TExtend |
  TInt |
  TBool |
  TIf |
  TElse |
  TTrue |
  TFalse |
  TThis |
  TLength |
  TWhile |
  TNew |
  TOp Char |
  TComOp Char |
  TNot |
  TEquals |
  TPeriod |
  TSemiColon |
  TLeftParen |
  TRightParen |
  TIdent String |
  TPrint |
  TIntLiteral Int |
  TFloatLiteral Float |
  TStringLiteral String |
  TReturn
  deriving( Eq, Show )

data Program
    = Program MainClass ClassDeclList
      deriving (Show, Eq)

data MainClass
    = MClass String String Statement
      deriving (Show, Eq)

data ClassDeclList
    = ClassDeclList ClassDecl ClassDeclList
    | CEmpty
  deriving (Show, Eq)

data ClassDecl = ClassDecl Ident Ident VarDeclList MethodDeclList
  deriving (Show, Eq)

data MethodDeclList
    = MethodDeclList MethodDecl MethodDeclList
    | MEmpty
    deriving (Show, Eq)
data MethodDecl
    = MethodDecl Type Ident FormalList VarDeclList StatementList Exp
    deriving (Show, Eq)

data VarDeclList =
    VarDeclList Type Ident VarDeclList
    | VEmpty
    deriving (Show, Eq)

data FormalList =
    FormalList Type Ident FormalList
    | FEmpty
  deriving (Show, Eq)

data Type =
    TypeIntArray
    | TypeBoolean
    | TypeInt
    | TypeIdent Ident
    deriving (Show, Eq)

data Statement
    = Statement String
    | SList StatementList
    | SIfElse Exp Statement Statement
    | SWhile Exp Statement
    | SPrint Exp
    | SEqual Ident Exp
    | SArrayEqual Ident Exp Exp
    | StatementError
    deriving (Show, Eq)

data StatementList
    = StatementList StatementList Statement
    | Empty
    deriving (Show, Eq)

data Exp
    = Exp String
    | ExpOp Exp Char Exp
    | ExpComOp Exp Char Exp
    | ExpArray Exp Exp -- "Exp [ Exp ]"
    | ExpFCall Exp Ident ExpList -- Exp . Ident ( ExpList )
    | ExpInt Int
    | ExpNewInt Exp
    | ExpBool Bool -- True or False
    | ExpIdent Ident
    | ExpNewIdent Ident -- new Ident ()
    | ExpExp Exp -- Exp ( Exp )
    | ExpThis
    | ExpNot Exp
    | ExpLength Exp
    | ExpError
    deriving (Show, Eq)

data Op
     = And
     | LessThan
     | Plus
     | Minus
     | Times
     deriving (Show, Eq)

type Ident = String
type Integer_Literal = Int
data ExpList
    = ExpList Exp ExpRest
    | ExpListEmpty
    | ExpListExp Exp
    deriving (Show, Eq)
data ExpRest
    = ExpRest Exp
    deriving (Show, Eq)


explist_to_exp_list :: ExpList -> [ Exp ]
explist_to_exp_list ExpListEmpty = []
explist_to_exp_list ( ExpListExp e ) = [ e ]
explist_to_exp_list ( ExpList e1 ( ExpRest e2 ) ) = [ e1, e2 ]

classdecllist_to_classdecl_list :: ClassDeclList -> [ ClassDecl ]
classdecllist_to_classdecl_list CEmpty = []
classdecllist_to_classdecl_list ( ClassDeclList d l ) = d : ( classdecllist_to_classdecl_list l )

methdecllist_to_methdecl_list :: MethodDeclList -> [ MethodDecl ]
methdecllist_to_methdecl_list MEmpty = []
methdecllist_to_methdecl_list ( MethodDeclList m l ) = m : ( methdecllist_to_methdecl_list l )

statementlist_to_statement_list :: StatementList -> [ Statement ]
statementlist_to_statement_list sl = helper [] sl
  where helper l Empty = l
        helper l ( StatementList sl s ) = helper ( s : l ) sl

formallist_to_formal_list :: FormalList -> [ ( Type, Ident ) ]
formallist_to_formal_list FEmpty = []
formallist_to_formal_list ( FormalList t i l ) = ( t, i ) : ( formallist_to_formal_list l )

vardecllist_to_vardecl_list :: VarDeclList -> [ ( Type, Ident ) ]
vardecllist_to_vardecl_list VEmpty = []
vardecllist_to_vardecl_list ( VarDeclList t i l ) = ( t, i ) : ( vardecllist_to_vardecl_list l )

mapi :: ( Int -> a -> b ) -> [ a ] -> [ b ]
mapi f l = ( reverse result )
  where ( _, result ) = foldl helper ( 0, [] ) l
        -- helper :: ( Int, [ b ] ) -> a -> ( Int, [ b ] )
        helper ( i, lo ) item = ( i + 1, ( f i item ) : lo )
