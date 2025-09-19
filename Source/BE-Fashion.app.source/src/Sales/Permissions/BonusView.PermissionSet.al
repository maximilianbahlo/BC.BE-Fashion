namespace BeTerna.Fashion.Sales;

permissionset 5079445 "Bonus - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Bonus, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Sales Bonus" = R,
        tabledata "BET FN Sales Bonus Item" = R,
        tabledata "BET FN Sales Bonus Entry" = R;
}