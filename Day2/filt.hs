-- accomplish the same as filter for built-in list, but only using foldl
filter_by_foldl :: ( a -> Bool ) -> [a] -> [a]
filter_by_foldl f l =
    reverse_list ( foldl helper init l )
    where
        helper accum elem = if f elem then ( elem : accum ) else accum
        init = []

reverse_list :: [a] -> [a]
reverse_list [] = []
reverse_list ( x : l ) = ( reverse_list l ) ++ [x]
