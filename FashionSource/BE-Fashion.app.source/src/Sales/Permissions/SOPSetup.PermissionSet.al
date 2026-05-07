namespace BeTerna.Fashion.Sales;

permissionset 5079450 "SOP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}