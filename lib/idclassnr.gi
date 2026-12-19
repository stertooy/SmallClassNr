###############################################################################
##
## IdClassNr( G )
##
InstallMethod(
    IdClassNr,
    "generic method",
    [ IsGroup ],
    function( G )
        local kG, class, size, ids;
        kG := NrConjugacyClasses( G );
        class := SCN.GetClass( kG );

        size := Size( G );
        ids := class.GroupsByOrder[ Position( class.Orders, size ) ];
        if Length( ids ) = 1 then
            return [ kG, ids[ 1 ] ];
        fi;

        if not IsBound( class.Identify ) then
            class.Identify := SCN.ReadData( kG, "identify.g" );
        fi;
        return [ kG, class.Identify.( size )( G ) ];
    end
);
