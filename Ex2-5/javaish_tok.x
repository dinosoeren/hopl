{
module JavaishTokenizer where
import JavaishUtils
}

%wrapper "basic"

$digit    = 0-9            -- digits
$alpha    = [a-zA-Z]       -- alphabetic characters
$graphic  = $printable # $white
$notquote = [$white $printable # \"]

@string  = \" ($graphic # \")* \"
@mstring  = \"{3} ( ( $notquote )* | ( $notquote+ ( \"{1,2} $notquote+ )* ) ) \"{3}

tokens :-
  $white+    ;
  "class"    { \s -> TClass }
  "new"      { \s -> TNew }
  "String"   { \s -> TString }
  "static"   { \s -> TStatic }
  "void"     { \s -> TVoid }
  "main"     { \s -> TMain }
  "return"   { \s -> TReturn }
  "public"   { \s -> TPublic }
  "extends"  { \s -> TExtend }
  "int"      { \s -> TInt }
  "boolean"  { \s -> TBool }
  "if"       { \s -> TIf }
  "else"     { \s -> TElse }
  "true"     { \s -> TTrue }
  "false"    { \s -> TFalse }
  "this"     { \s -> TThis }
  "length"   { \s -> TLength }
  "while"    { \s -> TWhile }
  \-?$digit+ { \s -> TIntLiteral( read s ) }
  \-?$digit+\.$digit+ { \s -> TFloatLiteral( read s ) }
  \-?$digit+\.$digit+e\-?$digit+ { \s -> TFloatLiteral( read s ) }
  "."        { \s -> TPeriod }
  "&&"       { \s -> TOp( head s ) }
  "!"        { \s -> TNot }
  [\+\-\*\/] { \s -> TOp( head s ) }
  "<"        { \s -> TComOp( head s ) }
  "="        { \s -> TEquals }
  ";"        { \s -> TSemiColon }
  "("        { \s -> TLeftParen }
  ")"        { \s -> TRightParen }
  $alpha[$alpha $digit \_ \']* { \s -> TIdent s }
  @string    { \s -> TStringLiteral( tail( init s ) ) } -- remove the quotes
  @mstring   { \s -> TStringLiteral( take ( length s - 6 ) ( drop 3 s ) ) } -- remove the quotes
  "{"        { \s -> TLeftBrace }
  "}"        { \s -> TRightBrace }
  ","        { \s -> TComma }
  "["        { \s -> TLeftBrack }
  "]"        { \s -> TRightBrack }
  "System.out.println" { \s -> TPrint }
