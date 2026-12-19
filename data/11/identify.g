return rec(
    27 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 3, 3 );
        if val = 8 then
            return 2;
        else
            return 3;
        fi;
    end,

    32 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 4 );
        if val1 = 5 then
            return 4;
        elif val1 = 0 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
            if val2 = 4 then
                return 5;
            elif val2 = 3 then
                return 7;
            elif val2 = 2 then
                return 8;
            else
                return 9;
            fi;
        elif val1 = 2 then
            return 6;
        elif val1 = 1 then
            return 10;
        else
            return 11;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 3 then
            return 21;
        else
            return 22;
        fi;
    end,

    720 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 15 );
        if val = 2 then
            return 29;
        else
            return 30;
        fi;
    end,

    1344 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 42 );
        if val = 0 then
            return 31;
        else
            return 32;
        fi;
    end,
);
