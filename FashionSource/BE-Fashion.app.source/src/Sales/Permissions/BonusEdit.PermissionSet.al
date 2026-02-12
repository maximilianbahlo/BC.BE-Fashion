namespace BeTerna.Fashion.Sales;

permissionset 5079446 "Bonus - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Bonus, Edit';
    IncludedPermissionSets = "Bonus - View";
    Permissions =
        tabledata "BET FN Sales Bonus" = imd,
        tabledata "BET FN Sales Bonus Item" = imd,
        tabledata "BET FN Sales Bonus Entry" = im;
}