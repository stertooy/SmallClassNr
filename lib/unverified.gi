###############################################################################
##
## LoadUnverifiedSmallClassNrGroups()
##
InstallGlobalFunction(
    LoadUnverifiedSmallClassNrGroups,
    function()
        SCN.Available := Union( List( SCN.Classifications, c -> c.ks ) );
    end
);
