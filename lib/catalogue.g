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
    return ReadAsFunction( path )();
end;

###############################################################################
##
## GetClass( k )
##
SCN.GetClass := function( k )
    local groups, entry, orders, byOrder, pos;
    if IsBound( SCN.Data[ k ] ) then
        return SCN.Data[ k ];
    fi;
    if not SmallClassNrGroupsAvailable( k ) then
        Error(
            "the library of groups of class number ",
            k, " is not available"
        );
    fi;

    groups := [];
    for entry in SCN.ReadData( k, "groups.g" ) do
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
