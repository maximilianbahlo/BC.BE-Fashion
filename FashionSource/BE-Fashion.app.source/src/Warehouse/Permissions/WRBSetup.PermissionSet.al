namespace BeTerna.Fashion.Warehouse;

permissionset 5079477 "WRB - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Receipt Book, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}