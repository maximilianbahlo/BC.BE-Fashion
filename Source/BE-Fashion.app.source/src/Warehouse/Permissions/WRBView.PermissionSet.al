namespace BeTerna.Fashion.Warehouse;

permissionset 5079475 "WRB - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Receipt Book, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Receipt Book" = R;
}