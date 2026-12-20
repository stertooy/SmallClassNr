###############################################################################
##
## LoadUnverifiedSmallClassNrGroups()
##
InstallGlobalFunction(
    LoadUnverifiedSmallClassNrGroups,
    function()
        SCN.Available := Union( SCN.Available, SCN.Unverified );
    end
);
