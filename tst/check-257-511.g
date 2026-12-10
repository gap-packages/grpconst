# Compare ConstructAllGroups with the SmallGroups library for orders 257
# to 511, as tst/construct-1-255.tst does for smaller orders. Not run by
# testall.g: it takes 12 minutes, 8 of them for order 384. 256 is left
# out: its groups come straight from the library.
#
#   gap tst/check-257-511.g

LoadPackage( "grpconst" );

failed := [];
for n in [ 257 .. 511 ] do
    t := Runtime();
    ids := List( Flat( ConstructAllGroups( n ) ), IdGroup );
    if SortedList( ids ) <>
       List( [ 1 .. NumberSmallGroups( n ) ], i -> [ n, i ] ) then
        Add( failed, n );
    fi;
    Print( n, ": ", Runtime() - t, " ms\n" );
od;

Print( "failed orders: ", failed, "\n" );
QuitGap( failed = [] );
