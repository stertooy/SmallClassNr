return rec(
    9 := function( G )
        if IsCyclic( G ) then
            return 1;
        else
            return 2;
        fi;
    end,

    24 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 6 );
        if val = 0 then
            return 4;
        elif val = 2 then
            return 5;
        else
            return 6;
        fi;
    end,

    72 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 9 ] then
                return 11;
            else
                return 14;
            fi;
        elif val1 = [ 8 ] then
            return 12;
        else
            return 13;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
        if val = 2 then
            return 18;
        else
            return 19;
        fi;
    end,
);
