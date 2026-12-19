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
        local id, entry, gens, G;
        id := Flat( arg );
        entry := SCN.GetEntry( id[ 1 ], id[ 2 ] );
        if ValueOption( "AsPermGroup" ) <> true and IsBound( entry.Code ) then
            G := PcGroupCode( entry.Code, entry.Size );
            SpecialPcgs( G );
        else
            gens := entry.Gens;
            G := Group( gens, () );
            SetSize( G, entry.Size );
            SetSmallGeneratingSet( G, gens );
            SetMinimalGeneratingSet( G, gens );
            SetNrMovedPoints( G, LargestMovedPoint( G ) );
        fi;
        SetNrConjugacyClasses( G, id[ 1 ] );
        SetIdClassNr( G, [ id[ 1 ], entry.i ] );
        return G;
    end
);
