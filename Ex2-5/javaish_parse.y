{
module JavaishParser where
import JavaishUtils
}

%name javaish
%tokentype { Token }
%error { parseError }

%token
  "class"                      { TClass }
  "new"                        { TNew }
  "String"                     { TString }
  "static"                     { TStatic }
  "void"                       { TVoid }
  "main"                       { TMain }
  "public"                     { TPublic }
  "return"                     { TReturn }
  "extends"                    { TExtend }
  "int"                        { TInt }
  "boolean"                    { TBool }
  "if"                         { TIf }
  "else"                       { TElse }
  "true"                       { TTrue }
  "false"                      { TFalse }
  "this"                       { TThis }
  "length"                     { TLength }
  "while"                      { TWhile }
  integer_literal              { TIntLiteral $$ }
  ident                        { TIdent $$ }
  "{"                          { TLeftBrace }
  "}"                          { TRightBrace }
  ","                          { TComma }
  "["                          { TLeftBrack }
  "]"                          { TRightBrack }
  op                           { TOp $$}
  comop                        { TComOp $$ }
  "("                          { TLeftParen }
  ")"                          { TRightParen }
  ";"                          { TSemiColon }
  "."                          { TPeriod }
  "!"                          { TNot }
  "="                          { TEquals }
  "System.out.println"         { TPrint }
%%

Program :
        MainClass ClassDeclList { Program $1 $2 }
        -- MainClass ClassDeclList { ( $1, $2 ) }

MainClass :
          "class" ident "{" "public" "static" "void" "main" "(" "String" "[" "]" ident ")" "{" Statement "}" "}" { MClass $2 $12 $15 }


ClassDeclList :
            ClassDecl ClassDeclList { ClassDeclList $1 $2 }
          |                         { CEmpty }

ClassDecl :
            "class" ident "{" VarDeclList MethodDeclList "}"
                { ClassDecl $2 "void" $4 $5 }
          | "class" ident "extends" ident "{" VarDeclList MethodDeclList "}"
                { ClassDecl $2 $4 $6 $7 }


MethodDeclList :
       MethodDecl MethodDeclList  { MethodDeclList $1 $2 }
     |                            { MEmpty }

MethodDecl :
         "public" Type ident "(" FormalList ")" "{" VarDeclList StatementList "return" Exp ";" "}"
           { MethodDecl $2 $3 $5 $8 $9 $11 }

VarDeclList :
       VarDeclListNonEmpty   { $1 }
     |                       { VEmpty }

VarDeclListNonEmpty :
       Type ident ";"                     { VarDeclList $1 $2 VEmpty }
     | Type ident ";" VarDeclListNonEmpty { VarDeclList $1 $2 $4 }

FormalList :
       Type ident            { FormalList $1 $2 FEmpty }
     | Type ident FormalList { FormalList $1 $2 $3 }

Type :
       "int" "[" "]"  { TypeIntArray }
     | "boolean"      { TypeBoolean }
     | "int"          { TypeInt }
     | ident          { TypeIdent $1 }

Statement :
      "{" StatementList "}"                        { SList $2 }
    | "if" "(" Exp ")" Statement "else" Statement  { SIfElse $3 $5 $7 }
    | "while" "(" Exp ")" Statement                { SWhile $3 $5 }
    | "System.out.println" "(" Exp ")" ";"         { SPrint $3 }
    | ident "=" Exp ";"                            { SEqual $1 $3 }
    | ident "[" Exp "]" "=" Exp ";"                { SArrayEqual $1 $3 $6 }

StatementList :
      Statement                { StatementList Empty $1 }
    | StatementList Statement  { StatementList $1 $2 }

Exp :
      Exp op Exp2        { ExpOp $1 $2 $3}
    | Exp comop Exp2     { ExpComOp $1 $2 $3}
    | Exp2               { $1 }

Exp2 :
      "!" Exp2           { ExpNot $2}
    | Exp3               { $1 }


Exp3 :
      Exp3 "[" Exp "]"                { ExpArray $1 $3}
    | Exp3 "." "length"               { ExpLength $1}
    | Exp3 "." ident "(" ExpList ")"  { ExpFCall $1 $3 $5}
    | integer_literal                 { ExpInt $1}
    | "true"                          { ExpBool True}
    | "false"                         { ExpBool False}
    | ident                           { ExpIdent $1}
    | "this"                          { ExpThis }
    | "new" "int" "[" Exp "]"         { ExpNewInt $4 }
    | "new" ident "(" ")"             { ExpNewIdent $2}
    | "(" Exp ")"                     { ExpExp $2}

ExpList :
          Exp          { ExpListExp $1 }
        | Exp ExpRest  { ExpList $1 $2 }
        |              { ExpListEmpty }

ExpRest :
     "," Exp      { ExpRest $2 }



{
parseError :: [Token] -> a
parseError _ = error "Parse error"
}
