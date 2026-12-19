return rec(
    32 := function( G )
        local val1, val2, val3, val4, val5;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 4 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 2, 4 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 4 );
                if val3 = 2 then
                    return 2;
                elif val3 = 4 then
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 4, 3 );
                    if val4 = 2 then
                        return 3;
                    else
                        val5 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 2, 3 );
                        if val5 = 4 then
                            return 5;
                        else
                            return 6;
                        fi;
                    fi;
                elif val3 = 1 then
                    return 4;
                else
                    return 7;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
                if val3 = 4 then
                    return 17;
                elif val3 = 2 then
                    val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                    if val4 = 3 then
                        return 18;
                    else
                        return 20;
                    fi;
                else
                    return 19;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 1 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 6 then
                    return 8;
                elif val3 = 2 then
                    return 11;
                else
                    return 14;
                fi;
            elif val2 = 2 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 2 then
                    return 9;
                else
                    return 12;
                fi;
            elif val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 2 then
                    return 10;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 2, 3 );
                    if val4 = 2 then
                        return 13;
                    else
                        return 16;
                    fi;
                fi;
            else
                return 15;
            fi;
        fi;
    end,

    44 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 21;
        else
            return 22;
        fi;
    end,

    48 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        if val = 3 then
            return 23;
        else
            return 24;
        fi;
    end,

    50 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 25 ] then
            return 25;
        else
            return 26;
        fi;
    end,

    80 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 4, 10 );
        if val = 0 then
            return 28;
        elif val = 5 then
            return 29;
        elif val = 1 then
            return 30;
        else
            return 31;
        fi;
    end,

    84 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 3, 4 ] then
            return 32;
        else
            return 33;
        fi;
    end,

    96 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
        if val = 0 then
            return 34;
        elif val = 2 then
            return 35;
        else
            return 36;
        fi;
    end,

    104 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 8 ] then
            return 37;
        else
            return 38;
        fi;
    end,

    128 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 4, 16 );
        if val = 2 then
            return 41;
        elif val = 3 then
            return 42;
        elif val = 5 then
            return 43;
        else
            return 44;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 6 then
            return 46;
        else
            return 47;
        fi;
    end,

    200 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 4 then
            return 48;
        else
            return 49;
        fi;
    end,

    240 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 6, 20 );
        if val = 1 then
            return 50;
        elif val = 3 then
            return 51;
        else
            return 52;
        fi;
    end,

    288 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 53;
        else
            return 54;
        fi;
    end,

    294 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 49 ] then
            return 55;
        else
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 7, 6, 2 );
            if val2 = 8 then
                return 56;
            else
                return 57;
            fi;
        fi;
    end,

    300 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 58;
        else
            return 59;
        fi;
    end,

    320 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 40 );
        if val = 0 then
            return 60;
        else
            return 61;
        fi;
    end,

    384 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 4, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 6 );
            if val2 = 2 then
                return 62;
            else
                val3 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 6, 3 );
                if val3 = 0 then
                    return 63;
                else
                    return 64;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
            if val2 = 2 then
                return 65;
            else
                val3 := SCN.IdClassNr.Helper.CenSqCount( G, 24 );
                if val3 = 2 then
                    return 66;
                else
                    return 67;
                fi;
            fi;
        fi;
    end,

    500 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 5, 2 );
        if val = 0 then
            return 72;
        else
            return 73;
        fi;
    end,

    1280 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 40 );
        if val1 = 2 then
            return 76;
        else
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 40, 3 );
            if val2 = 2 then
                return 77;
            else
                return 78;
            fi;
        fi;
    end,

    1920 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        if val = 1 then
            return 80;
        else
            return 81;
        fi;
    end,

    40320 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 8, 5040 );
        if val = 0 then
            return 90;
        elif val = 1 then
            return 91;
        else
            return 92;
        fi;
    end,
);
