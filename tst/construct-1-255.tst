gap> START_TEST("construct-1-255.tst");

# Each group of order n must occur exactly once. Flat, as the result may
# contain sublists of groups not proved to be non-isomorphic.
gap> ConstructsEachGroupOnce := function( n )
>     local ids;
>     ids := List( Flat( ConstructAllGroups( n ) ), IdGroup );
>     return SortedList( ids ) =
>            List( [ 1 .. NumberSmallGroups( n ) ], i -> [ n, i ] );
> end;;
gap> Filtered( [ 1 .. 255 ], n -> not ConstructsEachGroupOnce( n ) );
[  ]

#
gap> STOP_TEST( "construct-1-255.tst", 10000 );
