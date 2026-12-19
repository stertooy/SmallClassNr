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
    local groups, entry;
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

    SCN.Data[ k ] := rec(
        groups := groups,
        sizes := List( groups, g -> g.size )
    );
    return SCN.Data[ k ];
end;

###############################################################################
##
## GetEntry( k, i )
##
SCN.GetEntry := function( k, i )
    local groups, len;
    groups := SCN.GetClass( k ).groups;
    len := Length( groups );
    if not i in [ 1 .. len ] then
        if len = 1 then
            Error( "there is just 1 group of class number ", k );
        else
            Error( "there are just ", len, " groups of class number ", k );
        fi;
    fi;
    return groups[ i ];
end;
