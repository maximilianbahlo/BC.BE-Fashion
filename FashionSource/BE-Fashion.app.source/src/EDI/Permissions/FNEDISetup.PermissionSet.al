namespace BeTerna.Fashion.EDI;

permissionset 5079250 "FN EDI - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN EDI, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - Setup",
        "EIB - Setup",
        "EID - Setup",
        "EII - Setup",
        "EIO - Setup",
        "EIP - Setup",
        "EIR - Setup",
        "EIS - Setup",
        "EMP - Setup",
        "EOB - Setup",
        "EOD - Setup",
        "EOI - Setup",
        "EOO - Setup",
        "EOP - Setup",
        "EOR - Setup",
        "EOS - Setup",
        "EXP - Setup";
}