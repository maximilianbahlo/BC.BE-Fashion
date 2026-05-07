namespace BeTerna.Fashion.EDI;

permissionset 5138657 "FN EDI Retail, Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Retail-EDI, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN EDI Retail, View",
        "Gen-EDI - Edit",
        "EIB - Edit",
        "EID - Edit",
        "EIP - Edit",
        "EIR - Edit",
        "EMP - Edit",
        "EOI - Edit",
        "EOO - Edit",
        "EOS - Edit",
        "EXP - Edit";
}