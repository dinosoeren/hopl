-- red-black trees

data Color = R | B
data Tree elt = Empty | Node Color ( Tree elt ) elt ( Tree elt )
-- Node constructor has 4 parameters: color, left subtree, value, right subtree

type Set a = Tree a
-- Set is a type-synonym for Tree

empty :: Set elt
empty = Empty

member :: Ord elt => elt -> Set elt -> Bool
member x Empty = False
member x ( Node _ left x2 right ) = 
    if x == x2 then True
    else if x < x2 then member x left
    else member x right

{- alternate style
member x ( Node _ left x2 right ) | x < x2 = member x left
                                    | x == x2 = True
                                    | x > x2 = member x right
-}

map_tree :: ( a -> b ) -> ( Tree a ) -> ( Tree b )
map_tree _ Empty = Empty
map_tree f ( Node c left x right ) = Node c (map_tree f left) (f x) (map_tree f right)

insert :: Ord elt => elt -> Set elt -> Set elt
insert x s = makeBlack ( ins s )
    where ins Empty = Node R Empty x Empty
          ins ( Node c left x2 right ) = 
                if x < x2 then
                    balance c ( ins left ) x2 right
                else if x > x2 then
                    balance c left x2 ( ins right )
                else
                    Node c left x2 right
          makeBlack ( Node _ l x r ) = Node B l x r

set_remove :: Ord elt => elt -> ( Set elt ) -> ( Set elt )
set_remove _ Empty = Empty
set_remove x ( Node c left x2 right ) = 
    if x < x2 then balance c ( set_remove x left ) x2 right
    else if x > x2 then balance c left x2 ( set_remove x right )
    else rem left right -- x == x2
    where rem Empty Empty = Empty
          rem ( Node c2 l2 z r2 ) Empty = balance c ( set_remove x ( Node c2 l2 x2 r2 ) ) z Empty
          rem _ ( Node c2 l2 z r2 ) = balance c left z ( set_remove x ( Node c2 l2 x2 r2 ) )

balance B (Node R (Node R a x b) y c) z d = Node R (Node B a x b) y (Node B c z d)
balance B (Node R a x (Node R b y c)) z d = Node R (Node B a x b) y (Node B c z d)
balance B a x (Node R (Node R b y c) z d) = Node R (Node B a x b) y (Node B c z d)
balance B a x (Node R b y (Node R c z d)) = Node R (Node B a x b) y (Node B c z d)
balance color a x b = Node color a x b

tree_fold :: ( b -> a -> b ) -> b -> ( Tree a ) -> b
tree_fold _ x Empty = x
tree_fold f x ( Node _ left x2 right ) =
    tree_fold f y right
    where
        y = f foldleft x2
        foldleft = tree_fold f x left

show_tree_pre :: Show a => ( Tree a ) -> [Char]
show_tree_pre Empty = ""
show_tree_pre ( Node _ left x right ) = sl ++ ( show x ) ++ ", " ++ sr
    where
        sl = show_tree_pre left
        sr = show_tree_pre right

{-
st1 = Node B Empty 1 Empty
st3 = Node B Empty 3 Empty
st2 = Node B st1 2 st3
st5 = Node B Empty 5 Empty
st7 = Node B Empty 7 Empty
st6 = Node B st5 6 st7
t1 = Node B st2 4 st6
-}

st0 = Empty
st1 = insert 1 st0
st2 = insert 2 st1
st3 = insert 3 st2
st4 = insert 4 st3
st5 = insert 5 st4
st6 = insert 6 st5
t1 = insert 7 st6

k1 = tree_fold (+) 0 t1

t2 = set_remove 2 t1

k2 = tree_fold (+) 0 t2