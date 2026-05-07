namespace BeTerna.Fashion.Sales;

permissionset 5079452 "CIL - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Collective Invoice, Edit', MaxLength = 30;
    IncludedPermissionSets = "CIL - View";
    Permissions =
        tabledata "BET FN Collective Inv Lt Hdr" = IMD,
        tabledata "BET FN Collective Inv Lt Ln" = IMD;
}