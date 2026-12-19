###############################################################################
##
## IdClassNr
##
SCN.IdClassNr := rec();

###############################################################################
##
## Helper
##
SCN.IdClassNr.Helper := rec();

###############################################################################
##
## CCOCount( G, o, tests... )
##
SCN.IdClassNr.Helper.CCOCount := function( G, o, tests... )
    tests := Flat( tests );
    return Number( ConjugacyClasses( G ), C ->
        Order( Representative( C ) ) = o and
        ForAll( tests, test -> test( Representative( C ) ) )
    );
end;

###############################################################################
##
## CCOSCount( G, o, s, tests... )
##
SCN.IdClassNr.Helper.CCOSCount := function( G, o, s, tests... )
    tests := Flat( tests );
    return Number( ConjugacyClasses( G ), C ->
        Size( C ) = s and
        Order( Representative( C ) ) = o and
        ForAll( tests, test -> test( Representative( C ) ) )
    );
end;

###############################################################################
##
## CCOSCCount( G, o, s, tests... )
##
SCN.IdClassNr.Helper.CCOSCCount := function( G, o, s, tests... )
    tests := Flat( tests );
    return Number( ConjugacyClasses( G ), C ->
        Size( C ) = s and
        Order( Representative( C ) ) = o and
        ForAll( tests, test -> test( Centraliser( C ) ) )
    );
end;

###############################################################################
##
## CCOSPCount( G, o, s, p )
##
SCN.IdClassNr.Helper.CCOSPCount := function( G, o, s, p )
    return Number( ConjugacyClasses( G ), function( C )
        local g;
        if Size( C ) <> s then
            return false;
        fi;
        g := Representative( C );
        return Order( g ) = o and g ^ p in C;
    end );
end;

###############################################################################
##
## CenSqCount( G, s )
##
SCN.IdClassNr.Helper.CenSqCount := function( G, s )
    return Number( ConjugacyClasses( G ), C ->
        Size( C ) = s and
        IsCentral( G, Representative( C ) ^ 2 )
    );
end;

###############################################################################
##
## ClClSize( G, s, n )
##
SCN.IdClassNr.Helper.ClClSize := function( G, s, n )
    return ForAny( ConjugacyClasses( G ), C ->
        Size( C ) = s and
        Size( NormalClosure( G, [ Representative( C ) ] ) ) = n
    );
end;

###############################################################################
##
## DerAbInv( G, n )
##
SCN.IdClassNr.Helper.DerAbInv := function( G, n )
    local H, i;
    H := G;
    for i in [ 2 .. n ] do
        H := DerivedSubgroup( H );
    od;
    return AbelianInvariants( H );
end;
