###############################################################################
##
## IdClassNrToIdGroup( k, i )
##
InstallGlobalFunction(
    IdClassNrToIdGroup,
    { arg... } -> SCN.IdClassNrToOtherId( arg, "size", "idgroup" )
);

###############################################################################
##
## IdClassNrToPerfGrp( k, i )
##
InstallGlobalFunction(
    IdClassNrToPerfGrp,
    { arg... } -> SCN.IdClassNrToOtherId( arg, "size", "perfgrp" )
);

###############################################################################
##
## IdClassNrToPrimGrp( k, i )
##
InstallGlobalFunction(
    IdClassNrToPrimGrp,
    { arg... } -> SCN.IdClassNrToOtherId( arg, "primgrp" )
);

###############################################################################
##
## IdClassNrToTransGrp( k, i )
##
InstallGlobalFunction(
    IdClassNrToTransGrp,
    { arg... } -> SCN.IdClassNrToOtherId( arg, "transgrp" )
);

###############################################################################
##
## IdClassNrToAtlasName( k, i )
##
InstallGlobalFunction(
    IdClassNrToAtlasName,
    { arg... } -> SCN.IdClassNrToOtherId( arg, "atlasname" )
);
