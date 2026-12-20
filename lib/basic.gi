###############################################################################
##
## SmallClassNrGroupsAvailable( k )
##
InstallGlobalFunction(
    SmallClassNrGroupsAvailable,
    k -> k in SCN.Available
);

###############################################################################
##
## SmallClassNrGroup( k, i )
##
InstallGlobalFunction(
    SmallClassNrGroup,
    function( arg... )
        local k, i, entry, gens, G;
        k := Flat( arg )[ 1 ];
        i := Flat( arg )[ 2 ];
        entry := SCN.GetEntry( k, i );
        if ValueOption( "AsPermGroup" ) <> true and IsBound( entry.code ) then
            G := PcGroupCode( entry.code, entry.size );
            SpecialPcgs( G );
        else
            gens := entry.gens;
            G := Group( gens, () );
            SetSize( G, entry.size );
            SetSmallGeneratingSet( G, gens );
            SetMinimalGeneratingSet( G, gens );
            SetNrMovedPoints( G, LargestMovedPoint( G ) );
        fi;
        SetNrConjugacyClasses( G, k );
        SetIdClassNr( G, [ k, i ] );
        return G;
    end
);
