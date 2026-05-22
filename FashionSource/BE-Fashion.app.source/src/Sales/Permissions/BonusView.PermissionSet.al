namespace BeTerna.Fashion.Sales;

permissionset 5079445 "Bonus - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Bonus, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Sales Bonus" = R,
        tabledata "BET FN Sales Bonus Entry" = R,
        tabledata "BET FN Sales Bonus Item" = R;
}