return rec(
    64 := function( G )
        local val1, val2, val3, val4, val5, val6, N;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
            if val2 = 1 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 2 then
                    return 2;
                else
                    return 4;
                fi;
            elif val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                if val3 = 2 then
                    return 3;
                else
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 2, 3 );
                    if val4 = 0 then
                        return 5;
                    else
                        N := FrattiniSubgroup( DerivedSubgroup( G ) );
                        val5 := SCN.IdClassNr.Helper.CCOCount( G, 4, x ->
                            x ^ 2 in N
                        );
                        if val5 = 1 then
                            return 7;
                        else
                            return 8;
                        fi;
                    fi;
                fi;
            else
                return 6;
            fi;
        elif val1 = [ 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
            if val2 = 2 then
                return 9;
            elif val2 = 1 then
                return 10;
            else
                return 39;
            fi;
        elif val1 = [ 2, 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 4 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 1 then
                    return 11;
                else
                    return 14;
                fi;
            elif val2 = 0 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
                val4 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 2 then
                    val5 := SCN.IdClassNr.Helper.CCOSPCount( G, 4, 4, 3 );
                    if val4 = 1 then
                        if val5 = 5 then
                            return 12;
                        else
                            val6 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                            if val6 = 0 then
                                return 29;
                            else
                                return 30;
                            fi;
                        fi;
                    else
                        if val5 = 5 then
                            return 15;
                        else
                            val6 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                            if val6 = 4 then
                                return 32;
                            else
                                return 33;
                            fi;
                        fi;
                    fi;
                else
                    if val4 = 2 then
                        return 18;
                    elif val4 = 0 then
                        val5 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                        if val5 = 0 then
                            N := FrattiniSubgroup( DerivedSubgroup( G ) );
                            val6 := SCN.IdClassNr.Helper.CCOCount( G, 4, x ->
                                x ^ 2 in N
                            );
                            if val6 = 6 then
                                return 20;
                            else
                                return 26;
                            fi;
                        elif val5 = 4 then
                            return 24;
                        else
                            return 28;
                        fi;
                    else
                        return 22;
                    fi;
                fi;
            elif val2 = 3 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 1 then
                    return 13;
                else
                    return 16;
                fi;
            elif val2 = 2 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 2 then
                    return 17;
                elif val3 = 0 then
                    val4 := SCN.IdClassNr.Helper.CCOSPCount( G, 8, 4, 3 );
                    if val4 = 4 then
                        N := FrattiniSubgroup( DerivedSubgroup( G ) );
                        val5 := SCN.IdClassNr.Helper.CCOCount( G, 4, x ->
                            x ^ 2 in N
                        );
                        if val5 = 4 then
                            return 19;
                        else
                            return 25;
                        fi;
                    elif val4 = 0 then
                        return 23;
                    else
                        return 27;
                    fi;
                else
                    return 21;
                fi;
            else
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 8 );
                if val3 = 1 then
                    return 31;
                else
                    return 34;
                fi;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
            if val2 = 6 then
                val3 := SCN.IdClassNr.Helper.CCOSCCount(
                    G, 2, 4, IsElementaryAbelian
                );
                if val3 = 3 then
                    return 35;
                else
                    return 40;
                fi;
            elif val2 = 4 then
                return 36;
            elif val2 = 2 then
                return 37;
            else
                return 38;
            fi;
        fi;
    end,

    96 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
        if val = 0 then
            return 42;
        else
            return 43;
        fi;
    end,

    147 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSPCount( G, 7, 3, 2 );
        if val = 2 then
            return 44;
        elif val = 16 then
            return 45;
        else
            return 46;
        fi;
    end,

    160 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 20 );
        if val1 = [ 2, 2, 5 ] then
            if val2 = 4 then
                return 47;
            elif val2 = 1 then
                return 48;
            elif val2 = 5 then
                return 53;
            else
                return 54;
            fi;
        else
            if val2 = 2 then
                return 49;
            elif val2 = 1 then
                return 50;
            elif val2 = 3 then
                return 51;
            else
                return 52;
            fi;
        fi;
    end,

    168 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 14 );
        if val = 0 then
            return 55;
        elif val = 2 then
            return 56;
        else
            return 57;
        fi;
    end,

    192 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 4 then
            return 58;
        elif val = 3 then
            return 59;
        elif val = 6 then
            return 60;
        elif val = 5 then
            return 61;
        else
            return 62;
        fi;
    end,

    216 := function( G )
        local D, val1, val2, val3;
        D := DerivedSubgroup( G );
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 3, x -> x in D );
        if val1 = 1 then
            return 66;
        elif val1 = 6 then
            return 67;
        elif val1 = 2 then
            return 68;
        fi;
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 18 );
        if val2 = 0 then
            return 63;
        fi;
        D := DerivedSubgroup( D );
        val3 := SCN.IdClassNr.Helper.CCOCount( G, 6, x -> x ^ 2 in D );
        if val3 = 1 then
            return 64;
        else
            return 65;
        fi;
    end,

    243 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 3, 27 );
        if val = 4 then
            return 69;
        elif val = 0 then
            return 70;
        else
            return 71;
        fi;
    end,

    256 := function( G )
        local val1, val2, val3;
        val1 := DerivedLength( G );
        if val1 = 3 then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 16 );
            if val2 = 2 then
                return 73;
            elif val2 = 1 then
                val3 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 32 );
                if val3 = 2 then
                    return 74;
                else
                    return 75;
                fi;
            else
                return 76;
            fi;
        else
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 32 );
            if val2 = 2 then
                return 77;
            elif val2 = 3 then
                return 78;
            elif val2 = 5 then
                return 79;
            else
                return 80;
            fi;
        fi;
    end,

    336 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 7 );
        if val = 0 then
            return 81;
        else
            return 82;
        fi;
    end,

    378 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val1 = [ 7, 9 ] then
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 63, 6, 4 );
            if val2 = 6 then
                return 85;
            else
                return 86;
            fi;
        else
            return 87;
        fi;
    end,

    384 := G -> 87 + SCN.IdClassNr.Helper.CCOCount(
        G, 2, x -> not IsCentral( G, x )
    ),

    480 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 20 );
        if val = 2 then
            return 93;
        elif val = 1 then
            return 94;
        else
            return 95;
        fi;
    end,

    588 := function( G )
        local val1, val2;
        val1 := DerivedLength( G );
        if val1 = 3 then
            return 98;
        else
            val2 := SCN.IdClassNr.Helper.CCOSPCount( G, 7, 12, 2 );
            if val2 = 3 then
                return 99;
            else
                return 100;
            fi;
        fi;
    end,

    768 := function( G )
        local val1, val2, val3, val4, t;
        val1 := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 48 );
        if val1 = 2 then
            if val2 = 1 then
                return 103;
            elif val2 = 2 then
                return 104;
            fi;
            t := First( List( ConjugacyClasses( G ), Representative ),
                        x -> Order( x ) = 3 );
            val3 := SCN.IdClassNr.Helper.CCOSCount( G, 4, 48,
                x -> x ^ 2 in Group( t, Comm( x, t ) ^ 2 )
            );
            if val3 = 1 then
                return 105;
            else
                return 106;
            fi;
        fi;
        val3 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        if val3 = 0 then
            if val2 = 4 then
                return 107;
            elif val2 = 1 then
                return 108;
            elif val2 = 5 then
                return 109;
            else
                return 110;
            fi;
        elif val2 = 4 then
            return 111;
        elif val2 = 5 then
            return 114;
        fi;
        val4 := SCN.IdClassNr.Helper.CenSqCount( G, 24 );
        if val2 = 2 then
            if val4 = 2 then
                return 112;
            else
                return 113;
            fi;
        elif val4 = 2 then
            return 115;
        else
            return 116;
        fi;
    end,

    784 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 2 );
        if val = 1 then
            return 117;
        else
            return 118;
        fi;
    end,

    960 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 5 then
            return 120;
        else
            return 121;
        fi;
    end,

    1152 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 72 );
        if val = 0 then
            return 125;
        else
            return 126;
        fi;
    end,

    1600 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 5, 64, x ->
            Size( NormalClosure( G, [ x ] ) ) = 80
        );
        if val = 0 then
            return 130;
        elif val = 5 then
            return 131;
        else
            return 132;
        fi;
    end,

    1944 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 3 );
        if val = 3 then
            return 133;
        else
            return 134;
        fi;
    end,

    2500 := function( G )
        local val1, val2, x, z;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 5, 20 );
        if val1 = 5 then
            return 136;
        elif val1 = 6 then
            return 137;
        fi;
        x := Representative( First( ConjugacyClasses( G ), C ->
            Order( Representative( C ) ) = 25
        ) );
        z := x ^ 5;
        val2 := SCN.IdClassNr.Helper.CCOCount( G, 5, y -> Comm( y, y ^ x ) = z );
        if val2 = 1 then
            return 138;
        else
            return 139;
        fi;
    end,

    2560 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 80 );
        if val = 0 then
            return 140;
        else
            return 141;
        fi;
    end,

    2688 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CenSqCount( G, 84 );
        if val = 2 then
            return 142;
        else
            return 143;
        fi;
    end,

    3840 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 80 );
        if val1 = 0 then
            if val2 = 1 then
                return 146;
            else
                return 147;
            fi;
        else
            if val2 = 1 then
                return 148;
            else
                return 149;
            fi;
        fi;
    end,

    9408 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 3 );
        if val = [ 2, 2, 2, 2 ] then
            return 154;
        else
            return 155;
        fi;
    end,

    10752 := function( G )
        local val1, val2;
        val1 := IsPerfectGroup( G );
        if val1 then
            return 163;
        fi;
        val2 := IdClassNr( DerivedSubgroup( G ) )[ 2 ];
        return 155 + Position( [ 83, 84, 85, 86, 88, 89, 90 ], val2 );
    end,

    96768 := function( G )
        local val;
        val := IsFrattiniFree( G );
        if val then
            return 167;
        else
            return 168;
        fi;
    end,
);
