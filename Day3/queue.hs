data Stack a = S [a] | Empty

show_stack :: Show a => Stack a -> String
show_stack Empty = ""
show_stack ( S l ) = show l

instance ( Show a ) => ( Show ( Stack a ) ) where
    show = show_stack

push_stack :: ( Stack a ) -> a -> ( Stack a )
push_stack Empty x = S [x]
push_stack ( S l ) x = S ( x : l )

pop_stack :: ( Stack a ) -> ( Maybe a, Stack a )
pop_stack Empty = ( Nothing, Empty )
pop_stack ( S ( h : l ) ) = ( Just h, ( S l ) )

reverse_stack :: ( Stack a ) -> ( Stack a )
reverse_stack Empty = Empty
reverse_stack ( S l ) = ( S ( reverse l ) )

-- Two-stack queue
data Q a = Stacks ( Stack a ) ( Stack a )

show_queue :: Show a => Q a -> String
show_queue ( Stacks front back ) = ( show ( reverse_stack front ) ) ++ ( show back )

instance ( Show a ) => ( Show ( Q a ) ) where
    show = show_queue

enqueue :: ( Q a ) -> a -> ( Q a )
enqueue ( Stacks front back ) x = Stacks front ( push_stack back x )

dequeue :: ( Q a ) -> ( Maybe a, Q a )
dequeue ( Stacks Empty Empty ) = ( Nothing, ( Stacks Empty Empty ) )
dequeue ( Stacks Empty back ) = dequeue ( Stacks newfront Empty )
    where
        newfront = reverse_stack back
dequeue ( Stacks front back ) = ( ele, Stacks newfront back )
    where
        ( ele, newfront ) = pop_stack front

q0 = Stacks Empty Empty
q1 = enqueue q0 0
q2 = enqueue q1 2
q3 = enqueue q2 4
(first, q4) = dequeue q3