namespace BeTerna.Fashion.Sales;

permissionset 5079446 "Bonus - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Bonus, Edit';
    IncludedPermissionSets = "Bonus - View";
    Permissions =
        tabledata "BET FN Sales Bonus" = RIMD,
        tabledata "BET FN Sales Bonus Item" = RIMD,
        tabledata "BET FN Sales Bonus Entry" = Rimd;
}