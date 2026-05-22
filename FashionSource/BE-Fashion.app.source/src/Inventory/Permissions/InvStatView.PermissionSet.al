namespace BeTerna.Fashion.Inventory;

permissionset 5079356 "InvStat - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Statistics, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Availability Matrix Ln" = R,
        tabledata "BET FN First Receipt Date" = R,
        tabledata "BET FN In Season Item Trkg" = R,
        tabledata "BET FN Inventory Matrix" = R,
        tabledata "BET FN Last Receipt Date" = R,
        tabledata "BET FN Whole Sale Availability" = R;
}