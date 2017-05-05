{
  module JavaishTok where
}

%wrapper "posn"

$digit    = 0-9            -- digits
$alpha    = [a-zA-Z]       -- alphabetic characters
$graphic  = $printable # $white
$notquote = [$white $printable # \"]

@string  = \" ($graphic # \")* \"
@mstring  = \"{3} ( ( $notquote )* | ( $notquote+ ( \"{1,2} $notquote+ )* ) ) \"{3}

-- x{3}  === xxx
-- x{1,2} === (x) | (xx) | ...

tokens :-

  $white+    ;
  "class"    { \p s -> TClass p }
  "new"      { \p s -> TNew p }
  "String"   { \p s -> TString p }
  "static"   { \p s -> TStatic p }
  "void"     { \p s -> TVoid p }
  "main"     { \p s -> TMain p }
  "return"   { \p s -> TReturn p }
  "public"   { \p s -> TPublic p }
  "extends"  { \p s -> TExtend p }
  "int"      { \p s -> TInt p }
  "boolean"  { \p s -> TBool p }
  "if"       { \p s -> TIf p }
  "else"     { \p s -> TElse p }
  "true"     { \p s -> TTrue p }
  "false"    { \p s -> TFalse p }
  "this"     { \p s -> TThis p }
  "length"   { \p s -> TLength p }
  "while"    { \p s -> TWhile p }
  \-?$digit+ { \p s -> TIntLiteral p ( read s ) }
  \-?$digit+\.$digit+ { \p s -> TFloatLiteral p ( read s ) }
  \-?$digit+\.$digit+e\-?$digit+ { \p s -> TFloatLiteral p ( read s ) }
  "."        { \p s -> TPeriod p }
  "&&"       { \p s -> TOp p ( head s ) }
  "!"        { \p s -> TNot p }
  [\+\-\*\/] { \p s -> TOp p ( head s ) }
  "<"        { \p s -> TComOp p ( head s ) }
  "="        { \p s -> TEquals p }
  ";"        { \p s -> TSemiColon p }
  "("        { \p s -> TLeftParen p }
  ")"        { \p s -> TRightParen p }
  $alpha[$alpha $digit \_ \']* { \p s -> TIdent p s }
  @string    { \p s -> TStringLiteral p ( tail( init s ) ) } -- remove the quotes
  @mstring   { \p s -> TStringLiteral p ( take ( length s - 6 ) ( drop 3 s ) ) } -- remove the quotes
  "{"        { \p s -> TLeftBrace p }
  "}"        { \p s -> TRightBrace p }
  ","        { \p s -> TComma p }
  "["        { \p s -> TLeftBrack p }
  "]"        { \p s -> TRightBrack p }
  "System.out.println" { \p s -> TPrint p }
{
-- Each action has type :: String -> Token

-- The token type:
data Token =
          TLeftBrace AlexPosn |
          TRightBrace AlexPosn |
          TComma AlexPosn |
          TLeftBrack AlexPosn |
          TRightBrack AlexPosn |
          TClass AlexPosn |
          TPublic AlexPosn |
          TString AlexPosn |
          TStatic AlexPosn |
          TVoid AlexPosn |
          TMain AlexPosn |
          TExtend AlexPosn |
          TInt AlexPosn |
          TBool AlexPosn |
          TIf AlexPosn |
          TElse AlexPosn |
          TTrue AlexPosn |
          TFalse AlexPosn |
          TThis AlexPosn |
          TLength AlexPosn |
          TWhile AlexPosn |
          TNew AlexPosn |
          TOp AlexPosn Char |
          TComOp AlexPosn Char |
          TNot AlexPosn |
          TEquals AlexPosn |
          TPeriod AlexPosn |
          TSemiColon AlexPosn |
          TLeftParen AlexPosn |
          TRightParen AlexPosn |
          TIdent AlexPosn String |
          TPrint AlexPosn |
          TIntLiteral AlexPosn Int |
          TFloatLiteral AlexPosn Float |
          TStringLiteral AlexPosn String |
          TReturn AlexPosn
          deriving( Eq, Show )

tokenPosn :: Token -> AlexPosn
tokenPosn ( TLeftBrace p ) = p
tokenPosn ( TRightBrace p ) = p
tokenPosn ( TComma p ) = p
tokenPosn ( TLeftBrack p ) = p
tokenPosn ( TRightBrack p ) = p
tokenPosn ( TClass p ) = p
tokenPosn ( TPublic p ) = p
tokenPosn ( TString p ) = p
tokenPosn ( TStatic p ) = p
tokenPosn ( TVoid p ) = p
tokenPosn ( TMain p ) = p
tokenPosn ( TExtend p ) = p
tokenPosn ( TInt p ) = p
tokenPosn ( TBool p ) = p
tokenPosn ( TIf p ) = p
tokenPosn ( TElse p ) = p
tokenPosn ( TTrue p ) = p
tokenPosn ( TFalse p ) = p
tokenPosn ( TThis p ) = p
tokenPosn ( TWhile p ) = p
tokenPosn ( TNew p ) = p
tokenPosn ( TOp p _ ) = p
tokenPosn ( TComOp p _ ) = p
tokenPosn ( TNot p ) = p
tokenPosn ( TEquals p ) = p
tokenPosn ( TPeriod p ) = p
tokenPosn ( TSemiColon p ) = p
tokenPosn ( TLeftParen p ) = p
tokenPosn ( TRightParen p ) = p
tokenPosn ( TIdent p _ ) = p
tokenPosn ( TPrint p ) = p
tokenPosn ( TIntLiteral p _ ) = p
tokenPosn ( TFloatLiteral p _ ) = p
tokenPosn ( TStringLiteral p _ ) = p
tokenPosn ( TReturn p ) = p

}
