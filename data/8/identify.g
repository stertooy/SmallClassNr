return rec(
    8 := function( G )
        if IsCyclic( G ) then
            return 1;
        elif not IsElementaryAbelian( G ) then
            return 2;
        else
            return 3;
        fi;
    end,

    20 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.DerAbInv( G, 1 );
        if val = [ 4 ] then
            return 4;
        else
            return 5;
        fi;
    end,

    48 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOCount( G, 4 );
        if val = 4 then
            return 8;
        elif val = 2 then
            return 9;
        elif val = 1 then
            return 10;
        else
            return 11;
        fi;
    end,
);
