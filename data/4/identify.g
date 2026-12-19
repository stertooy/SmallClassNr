return rec(
    4 := function( G )
        if IsCyclic( G ) then
            return 1;
        else
            return 2;
        fi;
    end,
);
