SCN.Available := Union( List(
    Filtered( SCN.Classifications, c -> c.verified ), c -> c.ks
) );

###############################################################################
##
## ReadData( k, file )
##
SCN.ReadData := function( k, file )
    local path;
    path := Filename(
        DirectoriesPackageLibrary( "SmallClassNr", "data" ),
        Concatenation( String( k ), "/", file )
    );
    if path = fail then
        Error( "missing ", file, " for class number ", k );
    fi;
    return ReadAsFunction( path )();
end;

###############################################################################
##
## GetClass( k )
##
SCN.GetClass := function( k )
    local entries, groups, entry, orders, byOrder, pos;
    if IsBound( SCN.Data[ k ] ) then
        return SCN.Data[ k ];
    fi;
    if not SmallClassNrGroupsAvailable( k ) then
        Error(
            "the library of groups of class number ",
            k, " is not available"
        );
    fi;

    entries := SCN.ReadData( k, "groups.g" );
    groups := [];
    for entry in entries do
        if not entry.i in [ 1 .. Length( entries ) ] or
           IsBound( groups[ entry.i ] ) then
            Error( "invalid or duplicate group ID ", [ k, entry.i ] );
        fi;
        groups[ entry.i ] := entry;
    od;

    orders := Set( groups, g -> g.Size );
    byOrder := List( orders, size -> [] );
    for entry in groups do
        pos := PositionSorted( orders, entry.Size );
        Add( byOrder[ pos ], entry.i );
    od;
    SCN.Data[ k ] := rec(
        Groups := groups,
        Orders := orders,
        GroupsByOrder := byOrder
    );
    return SCN.Data[ k ];
end;

###############################################################################
##
## IdsBySize( class, size )
##
SCN.IdsBySize := function( class, size )
    local pos;
    pos := Position( class.Orders, size );
    if pos = fail then
        return [];
    fi;
    return class.GroupsByOrder[ pos ];
end;

###############################################################################
##
## UnloadData()
##
SCN.UnloadData := function()
    SCN.Data := [];
end;
