#
#
#

javaish_tok.hs: javaish_tok.x
	alex javaish_tok.x

javaish_parse.hs: javaish_parse.y
	happy -i javaish_parse.y

type_checker: type_checker.hs javaish_parse.hs javaish_tok.hs javaish_utils.hs
	ghc type_checker.hs javaish_parse.hs javaish_tok.hs javaish_utils.hs

test: type_checker test01.javaish
	./type_checker < test01.javaish
