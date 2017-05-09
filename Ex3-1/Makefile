#
#
#

clean:
	rm -f *.hi
	rm -f *.o
	rm -f *.info
	rm -f javaish_tok.hs
	rm -f javaish_parse.hs
	rm -f type_checker

javaish_tok.hs: javaish_tok.x
	alex javaish_tok.x

javaish_parse.hs: javaish_parse.y
	happy -i javaish_parse.y

type_checker: type_checker.hs javaish_parse.hs javaish_tok.hs javaish_utils.hs
	ghc type_checker.hs javaish_parse.hs javaish_tok.hs javaish_utils.hs

test: type_checker test01.javaish
	./type_checker < test01.javaish
