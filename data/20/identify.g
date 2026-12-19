return rec(
    20 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4, 5 ] then
            return 1;
        else
            return 2;
        fi;
    end,

    32 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 4, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 7 then
                return 3;
            else
                return 4;
            fi;
        elif val1 = [ 2, 8 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
            if val2 = 2 then
                return 5;
            elif val2 = 0 then
                return 6;
            else
                return 7;
            fi;
        elif val1 = [ 2, 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 2 );
            if val2 = 8 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                if val3 = 7 then
                    return 8;
                else
                    return 11;
                fi;
            elif val2 = 12 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                if val3 = 7 then
                    return 9;
                else
                    return 12;
                fi;
            elif val2 = 10 then
                return 10;
            elif val2 = 2 then
                return 13;
            else
                return 14;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
            if val2 = 0 then
                return 15;
            elif val2 = 6 then
                return 16;
            else
                return 17;
            fi;
        fi;
    end,

    56 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 8 ] then
            return 19;
        elif val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 1 then
                return 20;
            else
                return 21;
            fi;
        else
            return 22;
        fi;
    end,

    68 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 24;
        else
            return 25;
        fi;
    end,

    80 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 16 ] then
            return 27;
        elif val1 = [ 4, 4 ] then
            return 28;
        elif val1 = [ 2, 8 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 3 then
                return 29;
            else
                return 35;
            fi;
        elif val1 = [ 2, 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 10 );
            if val2 = 2 then
                return 30;
            elif val2 = 1 then
                return 31;
            elif val2 = 0 then
                return 32;
            else
                return 33;
            fi;
        else
            return 34;
        fi;
    end,

    84 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 2, 3 ] then
            return 36;
        else
            return 37;
        fi;
    end,

    96 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 4, 6 );
        if val = 0 then
            return 38;
        elif val = 6 then
            return 39;
        elif val = 8 then
            return 40;
        elif val = 1 then
            return 41;
        elif val = 3 then
            return 42;
        else
            return 43;
        fi;
    end,

    108 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 3, 4 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 3, 3 ] then
                return 44;
            else
                return 45;
            fi;
        elif val1 = [ 4 ] then
            return 46;
        elif val1 = [ 3, 3 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 3, 12 );
            if val2 = 2 then
                return 47;
            elif val2 = 0 then
                return 48;
            else
                return 49;
            fi;
        elif val1 = [ 2, 2, 3 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 3, 3 ] then
                return 50;
            else
                return 51;
            fi;
        else
            return 52;
        fi;
    end,

    128 := function( G )
        local val1, val2, val3, val4, val5;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 2, 8 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 2, 4 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
                val4 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 8 );
                if val3 = 1 then
                    if val4 = 4 then
                        return 53;
                    else
                        return 55;
                    fi;
                else
                    if val4 = 4 then
                        return 54;
                    else
                        return 56;
                    fi;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
                if val3 = 2 then
                    if val4 = 1 then
                        return 69;
                    else
                        return 70;
                    fi;
                else
                    if val4 = 1 then
                        return 75;
                    else
                        return 76;
                    fi;
                fi;
            fi;
        elif val1 = [ 4, 4 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 2, 4 ] then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
                if val3 = 1 then
                    return 57;
                else
                    return 58;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
                if val3 = 3 then
                    if val4 = 1 then
                        return 59;
                    else
                        return 63;
                    fi;
                elif val3 = 2 then
                    if val4 = 1 then
                        return 60;
                    else
                        val5 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 8, 3 );
                        if val5 = 4 then
                            return 65;
                        else
                            return 66;
                        fi;
                    fi;
                elif val3 = 1 then
                    if val4 = 1 then
                        return 61;
                    else
                        val5 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 8, 3 );
                        if val5 = 6 then
                            return 64;
                        else
                            return 68;
                        fi;
                    fi;
                else
                    if val4 = 1 then
                        return 62;
                    else
                        return 67;
                    fi;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 4 then
                return 71;
            elif val2 = 2 then
                return 72;
            elif val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 3 then
                    return 73;
                else
                    return 74;
                fi;
            else
                return 77;
            fi;
        fi;
    end,

    192 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 3 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            val3 := SCN.IdClassNr.Helper.DerAbInv( G, 3 );
            if val2 = [ 4 ] then
                if val3 = [ 4, 4 ] then
                    return 81;
                else
                    return 92;
                fi;
            else
                if val3 = [ 4, 4 ] then
                    return 85;
                else
                    return 93;
                fi;
            fi;
        elif val1 = [ 2, 2, 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 3, 4 ] then
                return 82;
            else
                return 89;
            fi;
        elif val1 = [ 4, 4 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            if val2 = [ 3, 4 ] then
                val3 := SCN.IdClassNr.Helper.CenSqCount( G, 12 );
                if val3 = 0 then
                    return 83;
                else
                    return 84;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
                if val3 = 0 then
                    return 90;
                else
                    return 91;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
            if val2 = 0 then
                return 86;
            elif val2 = 1 then
                return 87;
            else
                return 88;
            fi;
        fi;
    end,

    200 := function( G )
        local val1, val2, val3, val4;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 8 ] then
            if val2 = [ 25 ] then
                return 94;
            else
                val3 := SCN.IdClassNr.Helper.CCOSPCount( G, 5, 4, 2 );
                if val3 = 6 then
                    return 96;
                else
                    return 97;
                fi;
            fi;
        else
            if val2 = [ 25 ] then
                return 95;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
                if val3 = 0 then
                    return 98;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 5, 4, 2 );
                    if val4 = 6 then
                        return 99;
                    else
                        return 100;
                    fi;
                fi;
            fi;
        fi;
    end,

    240 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 10 );
        if val = 2 then
            return 102;
        elif val = 6 then
            return 103;
        elif val = 4 then
            return 104;
        else
            return 105;
        fi;
    end,

    260 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 65, 4, 8 );
        if val = 0 then
            return 107;
        else
            return 108;
        fi;
    end,

    272 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 8 ] then
            return 109;
        else
            return 110;
        fi;
    end,

    300 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 3, 4 ] then
            return 113;
        else
            return 114;
        fi;
    end,

    320 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 115;
        else
            return 116;
        fi;
    end,

    384 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 5 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 6 );
            if val2 = 3 then
                return 117;
            else
                return 118;
            fi;
        elif val1 = 4 then
            return 119;
        elif val1 = 3 then
            return 120;
        else
            return 121;
        fi;
    end,

    432 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 123;
        else
            return 124;
        fi;
    end,

    576 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 72 );
        if val = 0 then
            return 127;
        else
            return 128;
        fi;
    end,

    680 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 85, 8, 2 );
        if val = 0 then
            return 132;
        else
            return 133;
        fi;
    end,

    768 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val1 = 3 then
            return 136;
        elif val1 = 5 then
            return 138;
        elif val1 = 6 then
            return 141;
        elif val1 = 7 then
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 8 );
            if val2 = 0 then
                return 137;
            elif val2 = 6 then
                return 139;
            else
                return 140;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
            if val2 = 3 then
                return 142;
            else
                return 143;
            fi;
        fi;
    end,

    780 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 65, 12, 2 );
        if val = 4 then
            return 145;
        else
            return 146;
        fi;
    end,

    896 := function( G )
        local val1, val2, x;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val1 = 6 then
            return 150;
        elif val1 = 2 then
            x := Representative( First( ConjugacyClasses( G ), C ->
                Size( C ) = 14
            ) );
            val2 := SCN.IdClassNr.Helper.CCOCount( G, 14, y ->
                x * x ^ y = x ^ ( y ^ 3 )
            );
            if val2 = 1 then
                return 151;
            else
                return 152;
            fi;
        elif val1 = 3 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 1 then
                return 149;
            else
                return 153;
            fi;
        else
            return 154;
        fi;
    end,

    972 := function( G )
        local val1, val2, val3, classes, C, y, N;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 3, 36 );
        if val1 = 3 then
            return 156;
        fi;
        val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 9, 36, 2 );
        if val2 = 3 then
            return 157;
        fi;
        classes := ConjugacyClasses( G );
        C := First( classes, c -> Size( c ) = 4 );
        y := Representative( First( classes, c -> Size( c ) = 9 ) );
        N := Normaliser( G, Group( Representative( C ), y ) );
        val3 := SCN.IdClassNr.Helper.CCOCount( N, 9, x -> x ^ 3 in C );
        if val3 = 9 then
            return 158;
        else
            return 159;
        fi;
    end,

    1152 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2 ] then
            return 161;
        elif val = [ 2, 2 ] then
            return 162;
        else
            return 163;
        fi;
    end,

    1176 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 8 ] then
            return 165;
        elif val = [ 2, 2, 3 ] then
            return 166;
        else
            return 167;
        fi;
    end,

    1280 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 80 );
        if val = 1 then
            return 169;
        else
            return 170;
        fi;
    end,

    1440 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 72 );
        if val = 0 then
            return 171;
        else
            return 172;
        fi;
    end,

    1568 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 196, 3 );
            if val2 = 2 then
                return 173;
            else
                return 174;
            fi;
        else
            return 175;
        fi;
    end,

    1728 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 3 );
        if val = [ 2, 2, 2, 2 ] then
            return 176;
        else
            return 177;
        fi;
    end,

    2688 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 5 then
            return 181;
        elif val = 4 then
            return 182;
        else
            return 183;
        fi;
    end,

    3072 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val1 = 8 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
            if val2 = 0 then
                return 184;
            else
                return 186;
            fi;
        elif val1 = 6 then
            return 185;
        else
            return 187;
        fi;
    end,

    3584 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 28 );
        if val = 2 then
            return 189;
        else
            return 190;
        fi;
    end,

    3840 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 80 );
        if val = 1 then
            return 191;
        else
            return 192;
        fi;
    end,

    4704 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 2, 2, 2, 2 ] then
            return 195;
        else
            return 196;
        fi;
    end,

    61440 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
        if val = 1 then
            return 208;
        else
            return 209;
        fi;
    end,

    120960 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 360 );
        if val = 1 then
            return 211;
        else
            return 212;
        fi;
    end,
);
