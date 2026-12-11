gap> START_TEST("misc.tst");

# CyclicGenerator
gap> CyclicGenerator(TrivialGroup(IsPcGroup));
<identity> of ...
gap> CyclicGenerator(TrivialGroup(IsPermGroup));
()
gap> CyclicGenerator(TrivialGroup(IsFpGroup));
<identity ...>
gap> CyclicGenerator(Group(  (1,2,3,4), (1,3)(2,4), (1,4,3,2) ));
(1,2,3,4)

# UpwardsExtensionsNoCentre; record the factor that each pair reports
gap> ids := [];;
gap> SetInfoHandler( InfoGrpCon, function( cls, lev, msg )
>        if lev = 3 and StartsWith( msg[1], "  start factors of id" ) then
>            Add( ids, msg[2] );
>        fi;
>    end );
gap> oldlev := InfoLevel( InfoGrpCon );;
gap> SetInfoLevel( InfoGrpCon, 3 );
gap> res := UpwardsExtensionsNoCentre(PSL(3,4), 2);
[ <permutation group with 3 generators>, <permutation group with 3 generators>
    , <permutation group with 3 generators>, 
  <permutation group with 3 generators> ]
gap> SetInfoLevel( InfoGrpCon, oldlev );
gap> SetInfoHandler( InfoGrpCon, DefaultInfoHandler );
gap> ids;
[ [ 1, 1 ], [ 2, 1 ], [ 2, 1 ], [ 2, 1 ] ]
gap> List(res, Size);
[ 40320, 40320, 40320, 40320 ]
gap> List(res, StructureDescription);
[ "C2 x PSL(3,4)", "PSL(3,4) : C2", "PSL(3,4) : C2", "PSL(3,4) : C2" ]
gap> List(res, NrConjugacyClasses);
[ 20, 14, 14, 14 ]

#
gap> STOP_TEST( "misc.tst", 10000 );
