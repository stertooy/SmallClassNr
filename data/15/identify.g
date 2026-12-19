return rec(
    24 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
        if val = 0 then
            return 2;
        else
            return 3;
        fi;
    end,

    48 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 6 );
        if val1 = 0 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
            if val2 = 2 then
                return 6;
            elif val2 = 1 then
                return 7;
            elif val2 = 6 then
                return 9;
            else
                return 11;
            fi;
        elif val1 = 1 then
            return 8;
        elif val1 = 3 then
            return 10;
        else
            return 12;
        fi;
    end,

    54 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 1 then
            return 13;
        elif val = 4 then
            return 14;
        else
            return 15;
        fi;
    end,

    63 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 8 then
            return 17;
        else
            return 18;
        fi;
    end,

    72 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 6 );
        if val = 7 then
            return 19;
        elif val = 5 then
            return 20;
        elif val = 3 then
            return 21;
        else
            return 22;
        fi;
    end,

    144 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 3 then
            return 30;
        elif val1 = 5 then
            return 35;
        fi;
        val2 := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val1 = 1 then
            if val2 = 1 then
                return 28;
            elif val2 = 2 then
                return 31;
            else
                return 32;
            fi;
        elif val2 = 1 then
            return 29;
        elif val2 = 4 then
            return 33;
        else
            return 34;
        fi;
    end,

    180 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 2 then
            return 37;
        else
            return 38;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4, x -> IsCentral( G, x ^ 2 ) );
        if val = 1 then
            return 39;
        elif val = 0 then
            return 40;
        elif val = 4 then
            return 41;
        else
            return 42;
        fi;
    end,

    216 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 43;
        else
            return 44;
        fi;
    end,

    360 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 47;
        else
            return 48;
        fi;
    end,

    648 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 1 then
            return 51;
        else
            return 52;
        fi;
    end,

    768 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 8 );
        if val = 2 then
            return 53;
        elif val = 4 then
            return 54;
        else
            return 55;
        fi;
    end,

    1944 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 7 then
            return 58;
        else
            return 59;
        fi;
    end,
);
