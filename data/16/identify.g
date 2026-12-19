return rec(
    16 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 2 then
            return 1;
        elif val = 12 then
            return 2;
        elif val = 4 then
            return 3;
        elif val = 8 then
            return 4;
        else
            return 5;
        fi;
    end,

    40 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 8 ] then
            return 6;
        elif val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 1 then
                return 7;
            else
                return 8;
            fi;
        else
            return 9;
        fi;
    end,

    48 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 7 then
            return 10;
        else
            return 11;
        fi;
    end,

    52 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 12;
        else
            return 13;
        fi;
    end,

    64 := function( G )
        local D, val1, val2, val3, val4;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 8 ] then
            D := DerivedSubgroup( G );
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 8, x -> x in D );
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
            if val2 = 1 then
                if val3 = 1 then
                    return 15;
                elif val3 = 2 then
                    return 16;
                else
                    return 17;
                fi;
            elif val3 = 3 then
                return 35;
            elif val3 = 1 then
                return 36;
            else
                return 18;
            fi;
        elif val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 8 );
            if val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                if val3 = 2 then
                    return 19;
                elif val3 = 1 then
                    return 27;
                else
                    return 37;
                fi;
            elif val2 = 1 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                if val3 = 4 then
                    return 20;
                elif val3 = 2 then
                    return 21;
                elif val3 = 1 then
                    return 26;
                else
                    return 32;
                fi;
            elif val2 = 3 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                if val3 = 1 then
                    return 23;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                    if val4 = 0 then
                        return 29;
                    else
                        return 33;
                    fi;
                fi;
            elif val2 = 2 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                if val3 = 3 then
                    val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                    if val4 = 1 then
                        return 24;
                    else
                        return 30;
                    fi;
                else
                    return 28;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                if val3 = 1 then
                    return 25;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                    if val4 = 0 then
                        return 31;
                    else
                        return 34;
                    fi;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 3 then
                return 22;
            else
                return 38;
            fi;
        fi;
    end,

    96 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 3 then
                return 39;
            else
                return 45;
            fi;
        elif val1 = [ 2, 3 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 4, 4 ] then
                return 40;
            else
                return 44;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
            if val2 = 0 then
                return 41;
            elif val2 = 2 then
                return 42;
            else
                return 43;
            fi;
        fi;
    end,

    136 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 49;
        else
            return 50;
        fi;
    end,

    156 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 52;
        else
            return 53;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
        if val = 0 then
            return 55;
        else
            return 56;
        fi;
    end,

    216 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 6 );
        if val = 3 then
            return 58;
        elif val = 6 then
            return 59;
        else
            return 60;
        fi;
    end,

    384 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 3 );
            if val2 = [ 2, 2, 2, 2 ] then
                return 65;
            else
                return 71;
            fi;
        elif val1 = [ 3 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
            if val2 = 4 then
                return 66;
            elif val2 = 2 then
                return 67;
            else
                val3 := SCN.IdClassNr.Helper.CenSqCount( G, 24 );
                if val3 = 0 then
                    return 68;
                else
                    return 69;
                fi;
            fi;
        else
            return 70;
        fi;
    end,

    400 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 4 ] then
            return 72;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 1 then
                return 73;
            else
                return 74;
            fi;
        fi;
    end,

    448 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 1 then
            return 76;
        else
            val2 := SCN.IdClassNr.Helper.ClClSize( G, 7, 64 );
            if val2 then
                return 78;
            else
                return 77;
            fi;
        fi;
    end,

    576 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 7 then
            return 79;
        else
            return 80;
        fi;
    end,

    600 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 25 );
        if val = 0 then
            return 82;
        elif val = 2 then
            return 83;
        else
            return 84;
        fi;
    end,

    640 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 40 );
        if val = 0 then
            return 86;
        else
            return 87;
        fi;
    end,

    672 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 88;
        elif val = 1 then
            return 89;
        else
            return 90;
        fi;
    end,

    864 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 2, 2, 2, 2 ] then
            return 91;
        else
            return 92;
        fi;
    end,

    1200 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        if val = 1 then
            return 93;
        else
            return 94;
        fi;
    end,

    1344 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 1 then
            return 96;
        else
            val2 := SCN.IdClassNr.Helper.ClClSize( G, 7, 64 );
            if val2 then
                return 98;
            else
                return 97;
            fi;
        fi;
    end,

    1440 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 99;
        else
            return 100;
        fi;
    end,

    1536 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val1 = 6 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 0 then
                return 102;
            else
                return 107;
            fi;
        elif val1 = 4 then
            return 103;
        elif val1 = 2 then
            return 104;
        elif val1 = 5 then
            return 105;
        else
            return 106;
        fi;
    end,

    1920 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 4, 60 );
        if val = 0 then
            return 109;
        elif val = 2 then
            return 110;
        else
            return 111;
        fi;
    end,

    2160 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 45 );
        if val = 3 then
            return 113;
        else
            return 114;
        fi;
    end,

    2400 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 2, 2, 2, 2 ] then
            return 115;
        else
            return 116;
        fi;
    end,

    2688 := function( G )
        local D, val;
        D := DerivedSubgroup( G );
        val := SCN.IdClassNr.Helper.CCOCount( G, 4, x -> x in D );
        if val = 2 then
            return 117;
        elif val = 3 then
            return 118;
        else
            return 119;
        fi;
    end,

    30720 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
        if val = 1 then
            return 129;
        else
            return 130;
        fi;
    end,
);
