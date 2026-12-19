return rec(
    12 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 2;
        else
            return 3;
        fi;
    end,

    18 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 9 ] then
            return 4;
        else
            return 5;
        fi;
    end,
);
