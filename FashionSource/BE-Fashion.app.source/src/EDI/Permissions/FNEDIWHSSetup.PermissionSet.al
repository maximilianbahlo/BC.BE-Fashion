namespace BeTerna.Fashion.EDI;

permissionset 5138661 "FN EDI WHS, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN WHS-EDI, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - Setup",
        "EII - Setup",
        "EIO - Setup",
        "EIS - Setup",
        "EMP - Setup",
        "EOB - Setup",
        "EOD - Setup",
        "EOP - Setup",
        "EOR - Setup",
        "EOS - Setup",
        "EXP - Setup";
}