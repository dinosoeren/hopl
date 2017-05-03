-- Soeren Walls

import JavaishTok
import JavaishParse

main = do
    inStr <- getContents
    let parseTree = javaish( alexScanTokens inStr )
    -- putStrLn ("parseTree:" ++ show(parseTree))
    -- print "done"
    putStrLn ( program_to_html parseTree )

list :: String -> String
list body = "<ol>" ++ body ++ "</ol>"

list_item_li :: String -> String -> String -> String
list_item_li id text body = "<li>\n" ++ "\t<label for=\"" ++ id ++ "\">" ++ text ++ "</label>\n" ++ 
    "\t<input type=\"checkbox\" checked id=\"" ++ id ++ "\" />\n" ++ body ++ "</li>\n"

list_item_bottom text = "<li class=\"file\"><a>" ++ text ++ "</a></li>"

list_item :: String -> String -> String -> String
list_item id text body = list (list_item_li id text body)

program_to_html :: Program -> String
program_to_html ( Program m c ) = "<html>\n<head>\n<link rel=\"stylesheet\" type=\"text/css\" href=\"parsetree.css\">\n</head>\n<body>\n<ol class=\"tree\">\n" ++ ms ++ cs ++ "</ol>\n</body>\n</html>"
    where
        ms = list_item_li "main" "Main Class" (main_class_to_html m)
        cs = list_item_li "classdecllist" "Class Declaration List" (class_decl_list_to_html c "")

main_class_to_html :: MainClass -> String
main_class_to_html ( MClass name args body ) = list (desc ++ bodys)
    where
        desc = list_item_bottom ("Class Name: " ++ name ++ ", Args: " ++ args)
        bodys = statement_to_html body

statement_list_to_html :: StatementList -> String -> String
statement_list_to_html Empty body = body
statement_list_to_html ( StatementList Empty s ) body = 
    (list_item_li "statementlist" "Statement List" ss) 
    where
        ss = list ((statement_to_html s) ++ body)
statement_list_to_html ( StatementList rest s ) body = 
     statement_list_to_html rest ((statement_to_html s) ++ body)

statement_item :: String -> String -> String -> String
statement_item id name body = list_item_li ("statement" ++ id) (name) body

-- All different implementations for Statements.
statement_to_html :: Statement -> String
statement_to_html ( Statement s ) = list_item_bottom s
statement_to_html ( SList l ) = statement_item "statementlist" "Statement List" (list (statement_list_to_html l ""))
statement_to_html ( SIfElse expr body1 body2 ) = statement_item "ifelse" "If Else" (list (es ++ b1s ++ b2s))
    where
        es = expression_to_html expr
        b1s = statement_to_html body1
        b2s = statement_to_html body2
statement_to_html ( SWhile expr body ) = statement_item "while" "While" (list (es ++ bs))
    where
        es = expression_to_html expr
        bs = statement_to_html body
statement_to_html ( SPrint expr ) = statement_item "print" "Print" (list (expression_to_html expr))
statement_to_html ( SEqual var expr ) = statement_item "equal" "Equal" (list (vs ++ es))
    where
        vs = ident_to_html var 
        es = expression_to_html expr
statement_to_html ( SArrayEqual var ind val ) = statement_item "arrayequal" "ArrayEqual" (list (vs ++ inds ++ vals))
    where
        vs = ident_to_html var 
        inds = expression_to_html ind
        vals = expression_to_html val
statement_to_html StatementError = statement_item "error" "StatementError" ""
-- statement_to_html _ = statement_item "error" "Unimplemented" ""

ident_to_html :: Ident -> String
ident_to_html id = list_item_bottom (show id)

expression_item :: String -> String
expression_item text = list_item_bottom text

-- All different implementations for Expressions.
expression_to_html :: Exp -> String
expression_to_html ( Exp s ) = expression_item s
expression_to_html ( ExpOp left c right ) = list_item_li "expop" "Operation" text
    where
        text = list ( lefts ++ (list_item_bottom (show c)) ++ rights )
        lefts = expression_to_html left
        rights = expression_to_html right
expression_to_html ( ExpComOp left c right ) = expression_to_html ( ExpOp left c right )
expression_to_html ( ExpArray var ind ) = list_item_li "exparray" "Array" text
    where
        text = list ( vars ++ inds )
        vars = expression_to_html var
        inds = expression_to_html ind
expression_to_html ( ExpFCall var prop params ) = list_item_li "expfcall" "Function Call" text
    where
        text = list ( vars ++ props ++ paramss )
        vars = expression_to_html var
        props = ident_to_html prop
        paramss = explist_to_html params
expression_to_html ( ExpInt i ) = expression_item ( show i )
expression_to_html ( ExpNewInt name ) = list_item_li "expnewint" "New Integer Array" (expression_to_html name)
expression_to_html ( ExpBool b ) = expression_item ( show b )
expression_to_html ( ExpIdent id ) = expression_item ( ident_to_html id )
expression_to_html ( ExpNewIdent name ) = list_item_li "expnewident" "New Object" (expression_item name)
expression_to_html ( ExpExp expr ) = list_item_li "expexp" "Function" (expression_to_html expr)
expression_to_html ExpThis = expression_item "this"
expression_to_html ( ExpNot expr ) = list_item_li "expnot" "Not" (expression_to_html expr)
expression_to_html ( ExpLength expr ) = list_item_li "explen" "Length" (expression_to_html expr)
expression_to_html ExpError = expression_item "Expression Error"
-- expression_to_html _ = expression_item "Unimplemented" -- TODO: implement rest of expressions

explist_to_html :: ExpList -> String
explist_to_html ExpListEmpty = list_item_li "explist" "Expression List (Empty)" ""
explist_to_html ( ExpList first rest ) = list_item_li "explist" "Expression List" l
    where
        l = list (expression_to_html first ++ (exprest_to_html rest))
explist_to_html ( ExpListExp first ) = list_item_li "explist" "Expression List" l
    where
        l = list (expression_to_html first)

exprest_to_html :: ExpRest -> String
exprest_to_html ( ExpRest rest ) = list_item_li "exprest" "Expression Rest" r
    where
        r = list (expression_to_html rest)

class_decl_list_to_html :: ClassDeclList -> String -> String
class_decl_list_to_html CEmpty body = body
class_decl_list_to_html ( ClassDeclList c CEmpty ) body = 
    list (body ++ (class_decl_to_html c))
class_decl_list_to_html ( ClassDeclList c rest ) body = 
     class_decl_list_to_html rest (body ++ (class_decl_to_html c))

class_decl_to_html :: ClassDecl -> String
class_decl_to_html ( ClassDecl name parent varlist methodlist ) = 
    list_item_li "classdecl" ("Class " ++ name ++ " extends " ++ parent) (list (varlists ++ methodlists))
    where
        varlists = var_decl_list_to_html varlist ""
        methodlists = method_decl_list_to_html methodlist ""

var_decl_list_to_html :: VarDeclList -> String -> String
var_decl_list_to_html VEmpty body = body ++ (list_item_li "vardecllist" "Variable Declaration List (Empty)" "")
var_decl_list_to_html ( VarDeclList vartype varname VEmpty ) body =
    list_item "vardecllist" "Variable Declaration List" vars
    where
        vars = list (body ++ (var_decl_to_html vartype varname))
var_decl_list_to_html ( VarDeclList vartype varname rest ) body =
    var_decl_list_to_html rest (body ++ (var_decl_to_html vartype varname))

var_decl_to_html :: Type -> Ident -> String
var_decl_to_html vartype varname = 
    list_item_bottom (show vartype ++ " " ++ show varname)

method_decl_list_to_html :: MethodDeclList -> String -> String
method_decl_list_to_html MEmpty body = body ++ (list_item_li "methoddecllist" "Method Declaration List (Empty)" "")
method_decl_list_to_html ( MethodDeclList m MEmpty ) body = 
    list_item "methoddecllist" "Method Declaration List" ms
    where
        ms = list (body ++ (method_decl_to_html m))
method_decl_list_to_html ( MethodDeclList m rest ) body = 
     method_decl_list_to_html rest (body ++ (method_decl_to_html m))

method_decl_to_html :: MethodDecl -> String
method_decl_to_html ( MethodDecl mtype mname marglist varlist statementlist retval ) = 
    list_item_li "methoddecl" text (list body)
    where
        text = ("Method: public " ++ show mtype ++ " " ++ show mname ++ " ( " ++ show marglist ++ " )")
        body = (var_decl_list_to_html varlist "") ++ (statement_list_to_html statementlist "") ++ ret
        ret = list_item_li "return" "Return" (list (expression_to_html retval))

