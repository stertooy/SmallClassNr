###############################################################################
##
## IdClassNrToOtherId( old_id, arg... )
##
SCN.IdClassNrToOtherId := function( old_id, arg... )
    local k, i, entry, new_id, name;
    k := Flat( old_id )[ 1 ];
    i := Flat( old_id )[ 2 ];
    entry := SCN.GetEntry( k, i );
    new_id := [];
    for name in arg do
        if not IsBound( entry.( name ) ) then
            return fail;
        fi;
        Add( new_id, entry.( name ) );
    od;
    if Length( new_id ) = 1 then
        new_id := First( new_id );
    fi;
    return ShallowCopy( new_id );
end;
