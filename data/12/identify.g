return rec(
    12 := function( G )
        if IsCyclic( G ) then
            return 1;
        else
            return 2;
        fi;
    end,

    24 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 8 ] then
            return 3;
        elif val1 = [ 2, 4 ] then
            val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 1 );
            if val2 = 1 then
                return 4;
            else
                return 5;
            fi;
        else
            return 6;
        fi;
    end,

    36 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val1 = [ 4 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 9 ] then
                return 8;
            else
                return 11;
            fi;
        elif val1 = [ 9 ] then
            return 9;
        elif val1 = [ 2, 2 ] then
            val2 := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
            if val2 = [ 9 ] then
                return 10;
            else
                return 13;
            fi;
        else
            return 12;
        fi;
    end,

    48 := function( G )
        local val1, val2;
        val1 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
        val2 := SCN.IdClassNr.Helper.CCOSCount( G, 2, 12 );
        if val1 = 1 then
            if val2 = 1 then
                return 15;
            else
                return 16;
            fi;
        else
            if val2 = 1 then
                return 17;
            else
                return 18;
            fi;
        fi;
    end,

    72 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 8 ] then
            return 20;
        elif val = [ 2, 3 ] then
            return 21;
        else
            return 22;
        fi;
    end,

    96 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 2 );
        if val = [ 4, 4 ] then
            return 24;
        else
            return 25;
        fi;
    end,

    144 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 2, 4 ] then
            return 28;
        else
            return 29;
        fi;
    end,

    240 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 20 );
        if val = 0 then
            return 33;
        else
            return 34;
        fi;
    end,

    384 := G -> 35 + SCN.IdClassNr.Helper.CCOCount( G, 4 ),
);
