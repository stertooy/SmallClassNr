return rec(
    18 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 9 ] then
            return 1;
        else
            return 2;
        fi;
    end,

    36 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 3, 4 ] then
            return 3;
        else
            return 4;
        fi;
    end,

    48 := function( G )
        local val1, val2, val3, val4;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 6 );
            if val2 = 1 then
                return 5;
            elif val2 = 0 then
                return 6;
            elif val2 = 4 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 0 then
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 2, 3 );
                    if val4 = 0 then
                        return 7;
                    else
                        return 8;
                    fi;
                else
                    return 10;
                fi;
            else
                return 9;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
            if val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 6 );
                if val3 = 0 then
                    return 11;
                else
                    return 12;
                fi;
            elif val2 = 1 then
                return 13;
            else
                return 14;
            fi;
        fi;
    end,

    54 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 9 ] then
            return 15;
        else
            return 16;
        fi;
    end,

    60 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 2 ] then
            return 17;
        else
            return 18;
        fi;
    end,

    72 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 6 );
        if val = 5 then
            return 20;
        elif val = 3 then
            return 21;
        else
            return 22;
        fi;
    end,

    96 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
            if val2 = 1 then
                if val3 = 1 then
                    return 23;
                else
                    return 24;
                fi;
            else
                if val3 = 1 then
                    return 25;
                else
                    return 26;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 2 then
                return 27;
            elif val2 = 1 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
                if val3 = 2 then
                    return 28;
                else
                    return 29;
                fi;
            else
                return 30;
            fi;
        fi;
    end,

    108 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 3, 9 ] then
            return 31;
        elif val = [ 3, 3 ] then
            return 32;
        else
            return 33;
        fi;
    end,

    120 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 4 ] then
            return 35;
        else
            return 36;
        fi;
    end,

    144 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 9 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 4 ] then
                return 37;
            else
                return 38;
            fi;
        elif val1 = [ 3, 3 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 16 ] then
                return 39;
            elif val2 = [ 4 ] then
                return 42;
            elif val2 = [ 2, 8 ] then
                return 47;
            else
                return 49;
            fi;
        elif val1 = [ 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 2, 4 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 6 );
                if val3 = 2 then
                    return 40;
                else
                    return 41;
                fi;
            else
                return 48;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 18 );
            if val2 = 0 then
                return 43;
            elif val2 = 5 then
                return 44;
            elif val2 = 1 then
                return 45;
            else
                return 46;
            fi;
        fi;
    end,

    192 := function( G )
        local val1, val2, val3, val4;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 3 ] then
            if val2 = [ 4, 4 ] then
                return 51;
            else
                return 58;
            fi;
        else
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val3 = 0 and val2 = [ 4, 4 ] then
                val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
                if val4 = 2 then
                    return 52;
                else
                    return 57;
                fi;
            elif val2 = [ 2, 2, 2, 2 ] then
                if val3 = 2 then
                    return 53;
                else
                    return 54;
                fi;
            else
                val4 := SCN.IdClassNr.Helper.CenSqCount( G, 12 );
                if val4 = 0 then
                    return 55;
                else
                    return 56;
                fi;
            fi;
        fi;
    end,

    216 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 4 ] then
            return 60;
        elif val = [ 2, 2 ] then
            return 61;
        else
            return 62;
        fi;
    end,

    228 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 3, 4 ] then
            return 63;
        else
            return 64;
        fi;
    end,

    240 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        if val = 1 then
            return 65;
        else
            return 66;
        fi;
    end,

    288 := function( G )
        local val1, val2, val3, val4;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            val3 := SCN.IdClassNr.Helper.DerAbInv( G, 3 );
            if val2 = [ 9 ] then
                if val3 = [ 4, 4 ] then
                    return 67;
                else
                    return 74;
                fi;
            else
                if val3 = [ 2, 2, 2, 2 ] then
                    return 81;
                else
                    return 82;
                fi;
            fi;
        elif val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 36 );
            if val2 = 4 then
                val3 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 18, 3 );
                if val3 = 4 then
                    return 68;
                else
                    return 69;
                fi;
            elif val2 = 0 then
                return 70;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
                if val3 = 2 then
                    return 75;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 36, 3 );
                    if val4 = 2 then
                        return 76;
                    else
                        return 77;
                    fi;
                fi;
            fi;
        elif val1 = [ 2, 3 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 3, 4, 4 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 36 );
                if val3 = 1 then
                    return 71;
                else
                    return 72;
                fi;
            else
                return 73;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 2, 2 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 0 then
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 18, 3 );
                    if val4 = 1 then
                        return 78;
                    else
                        return 79;
                    fi;
                else
                    return 80;
                fi;
            else
                return 83;
            fi;
        fi;
    end,

    360 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 86;
        else
            return 87;
        fi;
    end,

    384 := function( G )
        local val1, val2, val3, D;
        val1 := DerivedLength( G );
        if val1 = 4 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 48 );
            if val2 = 0 then
                return 88;
            else
                return 89;
            fi;
        elif val1 = 2 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 48 );
            if val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 6, 3 );
                if val3 = 8 then
                    return 90;
                else
                    return 91;
                fi;
            else
                return 92;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 12 );
            if val2 = 6 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                if val3 = 1 then
                    return 93;
                else
                    return 95;
                fi;
            elif val2 = 10 then
                return 94;
            elif val2 = 5 then
                return 96;
            elif val2 = 9 then
                return 97;
            else
                D := DerivedSubgroup( G );
                val3 := SCN.IdClassNr.Helper.CCOCount( G, 2, x -> x in D );
                if val3 = 1 then
                    return 98;
                else
                    return 99;
                fi;
            fi;
        fi;
    end,

    432 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 12 );
        if val = 1 then
            return 101;
        elif val = 2 then
            return 102;
        elif val = 3 then
            return 103;
        else
            return 104;
        fi;
    end,

    480 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2, x -> not IsCentral( G, x ) );
        if val = 1 then
            return 106;
        elif val = 2 then
            return 107;
        elif val = 4 then
            return 108;
        else
            return 109;
        fi;
    end,

    648 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val1 = 1 then
            return 112;
        else
            val2 := SCN.IdClassNr.Helper.ClClSize( G, 8, 81 );
            if val2 then
                return 114;
            else
                return 113;
            fi;
        fi;
    end,

    672 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 115;
        else
            return 116;
        fi;
    end,

    900 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 9 ] then
            return 122;
        else
            return 123;
        fi;
    end,

    972 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 3, 12 );
        if val1 = 6 then
            return 124;
        else
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 9, 12, 2 );
            if val2 = 3 then
                return 125;
            else
                return 126;
            fi;
        fi;
    end,

    1008 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 1 then
            return 127;
        else
            return 128;
        fi;
    end,

    1296 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val1 = 1 then
            return 130;
        elif val1 = 2 then
            return 131;
        elif val1 = 6 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
            if val2 = 2 then
                return 132;
            else
                return 135;
            fi;
        elif val1 = 7 then
            val2 := SCN.IdClassNr.Helper.ClClSize( G, 8, 81 );
            if val2 then
                return 134;
            else
                return 133;
            fi;
        elif val1 = 3 then
            return 136;
        else
            return 137;
        fi;
    end,

    1920 := function( G )
        local val1, val2;
        val1 := DerivedLength( G );
        if val1 = 1 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 15 );
            if val2 = 2 then
                return 138;
            elif val2 = 1 then
                return 139;
            else
                return 141;
            fi;
        else
            return 140;
        fi;
    end,

    2058 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 7, 3 );
        if val = 2 then
            return 143;
        else
            return 144;
        fi;
    end,

    2160 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 45 );
        if val = 3 then
            return 145;
        else
            return 146;
        fi;
    end,

    2592 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 2, 2 ] then
            return 149;
        else
            return 150;
        fi;
    end,

    4704 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 2 ] then
            return 153;
        else
            return 154;
        fi;
    end,

    7056 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 4 then
            return 159;
        else
            return 160;
        fi;
    end,
);
