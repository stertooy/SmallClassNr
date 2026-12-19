###############################################################################
##
## IteratorSmallClassNrGroups( arg... )
##
InstallGlobalFunction(
    IteratorSmallClassNrGroups,
    function( arg... )
        local ksfv, iter;
        ksfv := CallFuncList( SCN.ExtractClassNrsAndSizes, arg );
        iter := rec(
            kGs := ksfv[ 1 ],
            sZs := ksfv[ 2 ],
            fnc := ksfv[ 3 ],
            vls := ksfv[ 4 ],
            apg := ValueOption( "AsPermGroup" ) = true,
            pos := [ 1, 1, fail ],
            nxt := fail,
            IsDoneIterator := SCN.IsDoneIterator,
            NextIterator := SCN.NextIterator,
            ShallowCopy := SCN.ShallowCopy
        );
        return IteratorByFunctions( iter );
    end
);

###############################################################################
##
## AllSmallClassNrGroups( arg... )
##
InstallGlobalFunction(
    AllSmallClassNrGroups,
    { arg... } -> List( CallFuncList( IteratorSmallClassNrGroups, arg ) )
);

###############################################################################
##
## OneSmallClassNrGroup( arg... )
##
InstallGlobalFunction(
    OneSmallClassNrGroup,
    { arg... } -> NextIterator(
        CallFuncList( IteratorSmallClassNrGroups, arg )
    )
);

###############################################################################
##
## NrSmallClassNrGroups( arg... )
##
InstallGlobalFunction(
    NrSmallClassNrGroups,
    function( arg... )
        local ksfv, n, k, lists, iter;
        ksfv := CallFuncList( SCN.ExtractClassNrsAndSizes, arg );
        n := 0;
        if IsEmpty( ksfv[ 3 ] ) then
            for k in ksfv[ 1 ] do
                lists := SCN.MatchingIdLists( SCN.GetClass( k ), ksfv[ 2 ] );
                n := n + Sum( lists, Length );
            od;
        else
            iter := CallFuncList( IteratorSmallClassNrGroups, arg );
            while not IsDoneIterator( iter ) do
                n := n + 1;
                NextIterator( iter );
            od;
        fi;
        return n;
    end
);
