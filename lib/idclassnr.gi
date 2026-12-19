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
        ids := SCN.IdsBySize( class, size );
        if Length( ids ) = 1 then
            return [ kG, ids[ 1 ] ];
        elif IsEmpty( ids ) then
            Error( "no catalogue entry for class number ", kG,
                   " and order ", size );
        fi;

        if not IsBound( class.Identify ) then
            class.Identify := SCN.ReadData( kG, "identify.g" );
        fi;
        return [ kG, class.Identify.( size )( G ) ];
    end
);
