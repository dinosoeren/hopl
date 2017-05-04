

javaish_tok.hs: javaish_tok.x
	alex javaish_tok.x

javaish_parse.hs: javaish_parse.y
	happy -i javaish_parse.y

javaish_parse: javaish_parse.hs javaish_tok.hs
	ghc javaish_parse.hs javaish_tok.hs

test: javaish_parse test01.javaish
	./javaish_parse < test01.javaish
