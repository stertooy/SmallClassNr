return rec(
    32 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
        if val = 9 then
            return 2;
        else
            return 3;
        fi;
    end,

    56 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 14 );
        if val = 2 then
            return 4;
        elif val = 1 then
            return 5;
        else
            return 6;
        fi;
    end,

    80 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 20 );
        if val1 = 1 then
            if val2 = 1 then
                return 8;
            else
                return 9;
            fi;
        else
            if val2 = 1 then
                return 10;
            else
                return 11;
            fi;
        fi;
    end,

    81 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 12 then
            return 12;
        elif val = 6 then
            return 13;
        elif val = 10 then
            return 14;
        else
            return 15;
        fi;
    end,

    128 := function( G )
        local val1, val2, val3, val4;
        val1 := DerivedLength( G );
        if val1 = 3 then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
            if val2 = [ 2, 4 ] then
                if val3 = 3 then
                    return 16;
                elif val3 = 2 then
                    val4 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 16 );
                    if val4 = 0 then
                        return 17;
                    else
                        return 18;
                    fi;
                else
                    return 19;
                fi;
            else
                if val3 = 1 then
                    return 25;
                elif val3 = 4 then
                    return 26;
                elif val3 = 2 then
                    return 27;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSCCount(
                        G, 2, 8, IsElementaryAbelian
                    );
                    if val4 = 2 then
                        return 28;
                    else
                        return 29;
                    fi;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 16 );
            if val2 = 4 then
                return 20;
            elif val2 = 5 then
                return 21;
            elif val2 = 0 then
                return 22;
            elif val2 = 1 then
                return 23;
            else
                return 24;
            fi;
        fi;
    end,

    168 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 32;
        else
            return 33;
        fi;
    end,

    192 := function( G )
        local val1, val2, val3;
        val1 := DerivedLength( G );
        if val1 = 4 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
            if val2 = 0 then
                if val3 = 0 then
                    return 34;
                else
                    return 40;
                fi;
            else
                if val3 = 0 then
                    return 35;
                else
                    return 36;
                fi;
            fi;
        elif val1 = 2 then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 4, 4 ] then
                return 37;
            else
                return 38;
            fi;
        else
            return 39;
        fi;
    end,

    294 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 7, 6, 2 );
        if val = 1 then
            return 44;
        else
            return 45;
        fi;
    end,

    324 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 3 then
            return 47;
        elif val = 4 then
            return 48;
        else
            return 49;
        fi;
    end,

    384 := function( G )
        local val1, val2, val3;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 24 );
        if val1 = 0 then
            return 51;
        elif val1 = 2 then
            return 53;
        fi;
        val2 := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val2 = 3 then
            return 52;
        fi;
        val3 := SCN.IdClassNr.Helper.CCOSCCount( G, 2, 24, IsElementaryAbelian );
        if val3 = 1 then
            return 54;
        else
            return 50;
        fi;
    end,

    648 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 61;
        else
            return 62;
        fi;
    end,

    1152 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 3 then
            return 70;
        else
            return 71;
        fi;
    end,

    1176 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 7, 24 );
        if val = 0 then
            return 72;
        elif val = 2 then
            return 73;
        else
            return 74;
        fi;
    end,

    3584 := function( G )
        local val1, val2, val3, val4, x, z, N;
        val1 := SCN.IdClassNr.Helper.CCOSCCount( G, 2, 56, IsElementaryAbelian );
        if val1 = 1 then
            val2 := SCN.IdClassNr.Helper.CCOSCCount( G, 2, 56, IsAbelian );
            if val2 = 2 then
                return 84;
            else
                return 85;
            fi;
        elif val1 = 2 then
            val2 := SCN.IdClassNr.Helper.ClClSize( G, 56, 512 );
            if val2 then
                return 86;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCCount(
                    G, 4, 56, H -> IsNormal( G, H )
                );
                if val3 = 7 then
                    return 90;
                else
                    return 88;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 56 );
            if val2 = 2 then
                return 82;
            fi;
        fi;

        val3 := SCN.IdClassNr.Helper.CCOSCCount( G, 4, 56, IsAbelian );
        if val3 = 0 then
            return 87;
        elif val3 = 9 then
            return 89;
        fi;
        x := Representative( First( ConjugacyClasses( G ), C ->
            Size( C ) = 56 and
            Representative( C ) ^ 2 in DerivedSubgroup( Centraliser( C ) )
        ) );
        z := x ^ 2;
        N := Normaliser( G, Group( x ) );
        val4 := SCN.IdClassNr.Helper.CCOCount( N, 4, y -> y ^ 2 = z );
        if val4 = 4 then
            return 81;
        else
            return 83;
        fi;
    end,

    3888 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 2 then
            return 91;
        else
            return 92;
        fi;
    end,

    32256 := function( G )
        local val;
        val := IsFrattiniFree( G );
        if val then
            return 99;
        else
            return 98;
        fi;
    end,
);
