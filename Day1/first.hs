-- run with ghci

data SLL a = Construct a ( SLL a ) | Empty -- a is a type like <T> 
-- Empty is a constructor for the type SLL

-- data Num a => SLL a = Construct

data StringOrInt = S [Char] | I Integer | L (SLL Integer) 

-- S and I are constructors, must start with cap letter

-- variables and function names must start with lowercase letter

trivial = Empty

l1 = Construct 5 Empty

-- :l Day1/first.hs (run code)
-- :t l1 (check type)
{- multi
line -}

l2 = Construct 5 ( Construct 7 Empty )

-- l3 = Construct "hello" l2

l4 = Construct ( S "hello" ) (Construct (I 5) Empty)

show_list :: Show a => ( SLL a ) -> [Char] -- :: Num a => Show a =>
show_list Empty = "null"
-- show_list (Construct x l) = (show x) ++ " - " ++ (show_list l)
show_list (Construct x l) = sx ++ " - " ++ sl
    where
        sl = show_list l
        sx = show x

nth :: ( SLL a ) -> ( Integer -> Maybe a ) -- currying
nth ( Construct x _ ) 0 = Just x
nth ( Construct _ l ) n = if n > 0 then nth l ( n - 1 ) else Nothing
nth Empty _ = Nothing

-- data Maybe a = Just a | Nothing

-- Day2 --

slength :: ( SLL a ) -> Integer
slength Empty = 0
slength ( Construct _ l ) = 1 + ( slength l )

smap :: ( SLL a ) -> ( a -> b ) -> ( SLL b )
smap Empty _ = Empty
smap ( Construct x l ) f = Construct ( f x ) ( smap l f )
-- l5 = smap l2 ( \x -> x + 2 )
-- show_list l5
-- "7 - 9 - null"

sfilter :: ( a -> Bool ) -> ( SLL a ) -> ( SLL a )
sfilter _ Empty = Empty
sfilter f ( Construct x l ) = 
    if f x then
        Construct x rest
    else
        rest
    where
        rest = sfilter f l

instance ( Show a ) => ( Show ( SLL a ) ) where
    show = show_list
-- in other words, if type 'a' is showable, then type 'list of a' is showable

-- sum = foldl (+) 0
-- sum [ 3, 7, 18, 4 ]

sfoldl :: ( b -> a -> b ) -> b -> ( SLL a ) -> b
sfoldl _ x Empty = x
sfoldl f x ( Construct x2 l ) =
    sfoldl f y l
    where
        y = f x x2

-- accomplish same as smap but only using sfoldl
foldmap :: ( SLL a ) -> ( a -> b ) -> ( SLL b )
foldmap l f = 
    sfoldl helper init l
    where
        helper accum elem = ( Construct ( f elem ) accum )
        init = Empty
-- this actually reverses the list

-- accomplish the same as sfilter for SLL, but only using sfoldl
foldfilter :: ( a -> Bool ) -> ( SLL a ) -> ( SLL a )
foldfilter f l =
    sfoldl helper init l
    where
        helper accum elem = if f elem then ( Construct elem accum ) else accum
        init = Empty