return rec(
    16 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
        if val1 = [ 2, 4 ] then
            if val2 = 2 then
                return 2;
            elif val2 = 0 then
                return 3;
            else
                return 4;
            fi;
        else
            if val2 = 4 then
                return 5;
            elif val2 = 0 then
                return 6;
            else
                return 7;
            fi;
        fi;
    end,

    28 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 8;
        else
            return 9;
        fi;
    end,

    40 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 8 ] then
            return 11;
        else
            return 12;
        fi;
    end,

    48 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 14;
        else
            return 15;
        fi;
    end,

    54 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 3, 6 );
        if val = 3 then
            return 16;
        elif val = 0 then
            return 17;
        else
            return 18;
        fi;
    end,

    96 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 2 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
            if val2 = 4 then
                return 19;
            else
                return 21;
            fi;
        elif val1 = 4 then
            return 20;
        elif val1 = 3 then
            return 22;
        else
            return 23;
        fi;
    end,

    100 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 5, 4, 2 );
        if val = 1 then
            return 24;
        elif val = 6 then
            return 25;
        else
            return 26;
        fi;
    end,
);
