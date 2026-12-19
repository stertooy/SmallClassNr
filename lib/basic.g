###############################################################################
##
## GetEntry( k, i )
##
SCN.GetEntry := function( k, i )
    local groups, len;
    groups := SCN.GetClass( k ).Groups;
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
