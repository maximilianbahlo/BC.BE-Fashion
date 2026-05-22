namespace BeTerna.Fashion.Inventory;

permissionset 5079357 "InvStat - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Statistics, Edit', MaxLength = 30;
    IncludedPermissionSets = "InvStat - View";
    Permissions =
        tabledata "BET FN Availability Matrix Ln" = RIMD,
        tabledata "BET FN First Receipt Date" = Rimd,
        tabledata "BET FN In Season Item Trkg" = Rimd,
        tabledata "BET FN Inventory Matrix" = RIMD,
        tabledata "BET FN Last Receipt Date" = Rimd,
        tabledata "BET FN Whole Sale Availability" = RIMD;
}