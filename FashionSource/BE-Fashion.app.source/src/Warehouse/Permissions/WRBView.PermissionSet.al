namespace BeTerna.Fashion.Warehouse;

permissionset 5079475 "WRB - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Receipt Book, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Receipt Book" = R;
}