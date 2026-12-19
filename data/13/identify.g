return rec(
    40 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 10 );
        if val = 0 then
            return 2;
        elif val = 2 then
            return 3;
        else
            return 4;
        fi;
    end,

    64 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 6 then
            return 6;
        elif val1 = 4 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
            if val2 = 6 then
                return 7;
            else
                return 9;
            fi;
        elif val1 = 5 then
            return 8;
        elif val1 = 3 then
            return 10;
        else
            return 11;
        fi;
    end,

    96 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
        if val = 1 then
            return 13;
        elif val = 0 then
            return 14;
        else
            return 15;
        fi;
    end,

    162 := function( G )
        local D, val1, val2;
        D := DerivedSubgroup( G );
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 3, x -> x in D );
        if val1 = 5 then
            return 22;
        elif val1 = 2 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 3 );
            if val2 = 4 then
                return 23;
            else
                return 24;
            fi;
        elif val1 = 7 then
            return 25;
        elif val1 = 4 then
            return 26;
        elif val1 = 6 then
            return 27;
        else
            return 28;
        fi;
    end,

    192 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
        if val1 = 0 then
            return 29;
        elif val1 = 1 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
            if val2 = 0 then
                return 30;
            else
                return 32;
            fi;
        else
            return 31;
        fi;
    end,

    216 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 34;
        else
            return 35;
        fi;
    end,

    1944 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 3, 216 );
        if val = 0 then
            return 52;
        else
            return 53;
        fi;
    end,
);
