return rec(
    8 := function( G )
        local val;
        val := SCN.IdClassNr.Helper.CCOSCount( G, 2, 2 );
        if val = 2 then
            return 2;
        else
            return 3;
        fi;
    end,
);
