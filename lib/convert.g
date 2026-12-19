###############################################################################
##
## IdClassNrToOtherId( old_id, arg... )
##
SCN.IdClassNrToOtherId := function( old_id, arg... )
    local entry, new_id, name;
    old_id := Flat( old_id );
    entry := SCN.GetEntry( old_id[ 1 ], old_id[ 2 ] );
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
