namespace BeTerna.Fashion.Sales;

permissionset 5079450 "SOP - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Order, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD;
}