gap> START_TEST( "Testing SmallClassNr - TransGrp checks" );

#
gap> max := First( PositiveIntegers, x -> not SmallClassNrGroupsAvailable( x ) ) - 1;;
gap> ForAll( [ 1 .. max ], k -> ForAll( [ 1 .. NrSmallClassNrGroups( k ) ], function( i )
>        local id;
>        id := IdClassNrToTransGrp( k, i );
>        return id = fail or
>            ( id[1] in [ 32, 48 ] and not TransitiveGroupsAvailable( id[1] ) ) or
>            IdClassNr( CallFuncList( TransitiveGroup, id ) ) = [ k, i ];
>    end ) );
true

#
gap> STOP_TEST( "transgrp.tst" );
