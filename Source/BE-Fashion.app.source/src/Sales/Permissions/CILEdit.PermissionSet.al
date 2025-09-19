namespace BeTerna.Fashion.Sales;

permissionset 5079452 "CIL - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Collective Invoice, Edit';
    IncludedPermissionSets = "CIL - View";
    Permissions =
        tabledata "BET FN Collective Inv Lt Hdr" = RIMD,
        tabledata "BET FN Collective Inv Lt Ln" = RIMD;
}