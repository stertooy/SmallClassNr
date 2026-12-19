###############################################################################
##
## ConditionList( arg... )
##
SCN.ConditionList := function( arg... )
    local fnc, vls, i;
    fnc := [];
    vls := [];
    i := 1;
    while i <= Length( arg ) do

        # Add function
        if IsFunction( arg[ i ] ) then
            Add( fnc, arg[ i ] );
            i := i + 1;
        else
            Add( fnc, NrConjugacyClasses );
        fi;

        # Add matching value
        if not IsBound( arg[ i ] ) or IsFunction( arg[ i ] ) then
            Add( vls, [ true ] );
        elif IsList( arg[ i ] ) then
            Add( vls, arg[ i ] );
            i := i + 1;
        else
            Add( vls, [ arg[ i ] ] );
            i := i + 1;
        fi;

    od;

    return [ fnc, vls ];
end;

###############################################################################
##
## ExtractClassNrsAndSizes( arg... )
##
SCN.ExtractClassNrsAndSizes := function( arg... )
    local con, fnc, vls, pos, kGs, sZs, sizes;
    con := CallFuncList( SCN.ConditionList, arg );
    fnc := con[ 1 ];
    vls := con[ 2 ];
    pos := Position( fnc, NrConjugacyClasses );
    kGs := PositiveIntegers;
    while pos <> fail do
        Remove( fnc, pos );
        kGs := Intersection( kGs, Remove( vls, pos ) );
        pos := Position( fnc, NrConjugacyClasses );
    od;

    pos := Position( fnc, Size );
    sZs := [];
    while pos <> fail do
        Remove( fnc, pos );
        sizes := Remove( vls, pos );
        if IsRange( sizes ) then
            Add( sZs, ShallowCopy( sizes ) );
        else
            Add( sZs, Set( sizes ) );
        fi;
        pos := Position( fnc, Size );
    od;
    SortBy( sZs, Length );
    return [ kGs, sZs, fnc, vls ];
end;

###############################################################################
##
## MatchingIdLists( class, sizes )
##
SCN.MatchingIdLists := function( class, sizes )
    local matches, orders, positions;
    if IsEmpty( sizes ) then
        return [ [ 1 .. Length( class.Groups ) ] ];
    fi;
    matches := order -> ForAll( sizes, values -> order in values );
    if Length( sizes[ 1 ] ) < Length( class.Orders ) then
        orders := Filtered( sizes[ 1 ], matches );
        return List( orders, order -> SCN.IdsBySize( class, order ) );
    fi;
    positions := PositionsProperty( class.Orders, matches );
    return class.GroupsByOrder{ positions };
end;

###############################################################################
##
## NextSmallClassNrGroup( itr, apg )
##
SCN.NextSmallClassNrGroup := function( itr, apg )
    local kGs, sZs, fnc, vls, pos, i, j, ids, kG, lists, G;
    kGs := itr!.kGs;
    sZs := itr!.sZs;
    fnc := itr!.fnc;
    vls := itr!.vls;
    pos := itr!.pos;
    i := pos[ 1 ];
    j := pos[ 2 ];
    ids := pos[ 3 ];
    while i <= Length( kGs ) do
        kG := kGs[ i ];
        if ids = fail then
            lists := SCN.MatchingIdLists( SCN.GetClass( kG ), sZs );
            if Length( lists ) = 1 then
                ids := lists[ 1 ];
            else
                ids := Concatenation( lists );
                Sort( ids );
            fi;
        fi;
        while j <= Length( ids ) do
            G := SmallClassNrGroup( kG, ids[ j ] : AsPermGroup := apg );
            j := j + 1;
            if ForAll(
                [ 1 .. Length( fnc ) ],
                k -> fnc[ k ]( G ) in vls[ k ]
            ) then
                return [ [ i, j, ids ], G ];
            fi;
        od;
        i := i + 1;
        j := 1;
        ids := fail;
    od;
    return [ [ i, j, fail ], fail ];
end;

###############################################################################
##
## NextIterator( itr )
##
SCN.NextIterator := function( itr )
    local apg, G;
    apg := ValueOption( "AsPermGroup" );
    if apg = fail then
        apg := itr!.apg;
    else
        apg := apg = true;
    fi;
    if IsBool( itr!.nxt ) or apg <> itr!.apg then
        itr!.nxt := SCN.NextSmallClassNrGroup( itr, apg );
    fi;
    itr!.pos := itr!.nxt[ 1 ];
    G := itr!.nxt[ 2 ];
    if not IsBool( G ) then
        itr!.nxt := fail;
    fi;
    return G;
end;

###############################################################################
##
## IsDoneIterator( itr )
##
SCN.IsDoneIterator := function( itr )
    local nxt;
    if not IsBool( itr!.nxt ) then
        return IsBool( itr!.nxt[ 2 ] );
    fi;
    nxt := SCN.NextSmallClassNrGroup( itr, itr!.apg );
    itr!.nxt := nxt;
    if IsBool( nxt[ 2 ] ) then
        return true;
    fi;
    return false;
end;

###############################################################################
##
## ShallowCopy( itr )
##
SCN.ShallowCopy := itr -> rec(
    kGs := itr!.kGs,
    sZs := itr!.sZs,
    fnc := itr!.fnc,
    vls := itr!.vls,
    apg := itr!.apg,
    pos := itr!.pos,
    nxt := itr!.nxt
);
