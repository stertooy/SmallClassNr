return rec(
    16 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 4 );
        if val = 2 then
            return 2;
        elif val = 1 then
            return 3;
        else
            return 4;
        fi;
    end,
);
