namespace BeTerna.Fashion.EDI;

permissionset 5138659 "FN EDI WHS, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN WHS-EDI, View', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - View",
        "EII - View",
        "EIO - View",
        "EIS - View",
        "EMP - View",
        "EOB - View",
        "EOD - View",
        "EOP - View",
        "EOR - View",
        "EOS - View",
        "EXP - View";
}