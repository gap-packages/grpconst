gap> START_TEST("irred.tst");

# IrreducibleGroups falls back to IrreducibleGroupsByEmbeddings where
# irredsol has no data; check it against irredsol for p^n * size <= 500.
gap> ids := G -> SortedList( List( G, IdGroup ) );;
gap> cases := [];;
gap> for q in Filtered( [ 4 .. 500 ], q -> IsPrimePowerInt( q ) and not IsPrime( q ) ) do
>      p := SmallestRootInt( q );
>      for size in [ 1 .. QuoInt( 500, q ) ] do
>        Add( cases, [ LogInt( q, p ), p, size ] );
>      od;
>    od;
gap> Length( cases );
368
gap> Filtered( cases,
>        c -> ids( CallFuncList( IrreducibleGroupsByEmbeddings, c ) ) <>
>             ids( CallFuncList( IrreducibleGroupsByCatalogue, c ) ) );
[  ]

#
gap> STOP_TEST( "irred.tst", 10000 );
