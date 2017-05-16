
compileProg :: Program -> IO ()
compileProg p = ""

compileExp :: Exp -> String
compileExp ( Exp e p ) =
    case e of
        ExpOp eL op eR ->
            "(" ++ compileExp eL ++ ")" ++ [ op ] ++ "(" ++ ( compileExp eR ) ++ ")"

main = do
  inStr <- getContents
  let tokens = alexScanTokens inStr
  let parseTree = javaish( tokens ) ( AlexPn 1 1 1 )
  let classes = buildClassTable parseTree
  interpret classes parseTree
