namespace BeTerna.Fashion.EDI;

permissionset 5138660 "FN EDI WHS, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN WHS-EDI, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN EDI WHS, View",
        "Gen-EDI - Edit",
        "EII - Edit",
        "EIO - Edit",
        "EIS - Edit",
        "EMP - Edit",
        "EOB - Edit",
        "EOD - Edit",
        "EOP - Edit",
        "EOR - Edit",
        "EOS - Edit",
        "EXP - Edit";
}