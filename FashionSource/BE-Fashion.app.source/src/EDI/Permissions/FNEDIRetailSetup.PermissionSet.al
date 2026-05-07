namespace BeTerna.Fashion.EDI;

permissionset 5138658 "FN EDI Retail, Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail-EDI, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - Setup",
        "EIB - Setup",
        "EID - Setup",
        "EIP - Setup",
        "EIR - Setup",
        "EMP - Setup",
        "EOI - Setup",
        "EOO - Setup",
        "EOS - Setup",
        "EXP - Setup";
}