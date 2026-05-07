namespace BeTerna.Fashion.EDI;

permissionset 5138656 "FN EDI Retail, View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail-EDI, View', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - View",
        "EIB - View",
        "EID - View",
        "EIP - View",
        "EIR - View",
        "EMP - View",
        "EOI - View",
        "EOO - View",
        "EOS - View",
        "EXP - View";
}