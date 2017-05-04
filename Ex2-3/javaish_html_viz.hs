import JavaishTok
import JavaishParse

main = do
  inStr <- getContents
  let parseTree = javaish( alexScanTokens inStr )
  putStrLn ( front_matter ++ ( program_to_html parseTree ) ++ back_matter )

front_matter = "<html><head><link rel=\"stylesheet\" type=\"text/css\" href=\"tree.css\"></head><body>"
back_matter = "</body></html>"

nonterm_to_html :: String -> String -> String -> [ String ] -> String
nonterm_to_html tag role label children =
  "<li>"
  ++"<label for=\"" ++ tag ++ "\">(" ++ role ++ ") " ++ label ++ "</label>"
  ++"<input type=\"checkbox\" id=\"" ++ tag ++ "\" />"
  ++"<ol>"++( foldl (++) "" children )++"</ol>"
  ++"</li>"

term_to_html :: String -> String -> String
term_to_html role label = "<li class=\"file\">("++role++") "++label++"</li>"

program_to_html :: Program -> String
program_to_html ( Program m c ) =
  "<ol class=\"tree\"><li>"++body++"</li></ol>"
  where body = nonterm_to_html tag "root" "Program" children
        children = ( main_class_to_html "main" tag m ) :
                   ( mapi helper classes )
        tag = "Pr"
        classes = classdecllist_to_classdecl_list c
        helper i c = classdecl_to_html ( "c" ++ ( show i ) ) tag c

main_class_to_html :: String -> String -> MainClass -> String
main_class_to_html role ptag ( MClass name args body ) =
  nonterm_to_html tag role "Main" children
  where
    children = [ term_to_html "name" name,
                 term_to_html "args" args,
                 stmt_to_html "body" tag body ]
    tag = ptag ++ role ++ "Mn"

classdecl_to_html :: String -> String -> ClassDecl -> String
classdecl_to_html role ptag ( ClassDecl name extender fdecls mdecls ) =
  nonterm_to_html tag role "Class" children
  where tag = ptag ++ role ++ "Cd"
        children = [ term_to_html "name" name, term_to_html "extends" extender ]
                   ++ ( mapi fhelper fields )
                   ++ ( mapi mhelper methods )
        fields  = vardecllist_to_vardecl_list fdecls
        methods = methdecllist_to_methdecl_list mdecls
        fhelper i ( t, id ) = vardecl_to_html ( "f" ++ ( show i ) ) tag t id
        mhelper i m = methoddecl_to_html ( "m" ++ ( show i ) ) tag m

methoddecl_to_html :: String -> String -> MethodDecl -> String
methoddecl_to_html ptag role ( MethodDecl retTy name formals vars body retExp ) =
  nonterm_to_html tag role "Method" children
  where tag = ptag ++ role ++ "Md"
        children = [ type_to_html tag "retTy" retTy,
                     term_to_html "name" name ]

stmt_to_html :: String -> String -> Statement -> String
stmt_to_html role ptag ( SPrint e ) =
  nonterm_to_html ( ptag ++ "P" ) role "Print" [ exp_to_html "param" ptag e ]
stmt_to_html role ptag _ = "Unimplemented"

statement_list_to_html :: StatementList -> String
statement_list_to_html Empty = ""
statement_list_to_html ( StatementList l s ) =
  ( statement_list_to_html l ) ++ ( stmt_to_html "" "" s )

type_to_html :: String -> String -> Type -> String
type_to_html role ptag t = ""

exp_to_html :: String -> String -> Exp -> String
exp_to_html role ptag exp =
  let tag = ptag ++ "Ex" in
  case exp of
    ( ExpOp e1 op e2 ) ->
      nonterm_to_html tag role "Op" [ exp_to_html "eL" ptag e1,
                                      term_to_html "op" ( show op ),
                                      exp_to_html "eR" ptag e2 ]
    ( ExpComOp _ _ _ ) -> "Unimplemented"
    ( ExpArray _ _ )   -> "Unimplemented"
    ( ExpFCall _ _ _ ) -> "Unimplemented"
    ( ExpInt i )       -> term_to_html role ( show i )
    _ -> "Unimplemented"

vardecl_to_html :: String -> String -> Type -> Ident -> String
vardecl_to_html role ptag t id = ""


exp_list_to_html :: ExpList -> String
exp_list_to_html ExpListEmpty = ""
exp_list_to_html ( ExpListExp e ) = exp_to_html "" "" e
exp_list_to_html ( ExpList e1 ( ExpRest e2 ) ) = exp_to_html "" "" e1 ++ exp_to_html "" "" e2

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

vardecllist_to_vardecl_list :: VarDeclList -> [ ( Type, Ident ) ]
vardecllist_to_vardecl_list VEmpty = []
vardecllist_to_vardecl_list ( VarDeclList t i l ) = ( t, i ) : ( vardecllist_to_vardecl_list l )

mapi :: ( Int -> a -> b ) -> [ a ] -> [ b ]
mapi f l = reverse result
  where ( _, result ) = foldl helper ( 0, [] ) l
        -- helper :: ( Int, [ b ] ) -> a -> ( Int, [ b ] )
        helper ( i, lo ) item = ( i + 1, ( f i item ) : lo )
