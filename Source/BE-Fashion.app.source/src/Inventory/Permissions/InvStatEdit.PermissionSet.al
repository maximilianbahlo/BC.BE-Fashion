namespace BeTerna.Fashion.Inventory;

permissionset 5079357 "InvStat - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Statistics, Edit';
    IncludedPermissionSets = "InvStat - View";
    Permissions =
        tabledata "BET FN Availability Matrix Ln" = Rimd,
        tabledata "BET FN Whole Sale Availability" = Rimd,
        tabledata "BET FN In Season Item Trkg" = Rimd,
        tabledata "BET FN Inventory Matrix" = Rimd,
        tabledata "BET FN First Receipt Date" = Rimd,
        tabledata "BET FN Last Receipt Date" = Rimd;
}