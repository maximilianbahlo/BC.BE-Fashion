namespace BeTerna.Fashion.Warehouse;

permissionset 5079471 "WRT - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Receipt, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd,
        tabledata "BET FN Container Type" = RIMD;
}