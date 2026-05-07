namespace BeTerna.Fashion.Sales;

permissionset 5079446 "Bonus - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Bonus, Edit', MaxLength = 30;
    IncludedPermissionSets = "Bonus - View";
    Permissions =
        tabledata "BET FN Sales Bonus" = IMD,
        tabledata "BET FN Sales Bonus Item" = IMD,
        tabledata "BET FN Sales Bonus Entry" = im;
}