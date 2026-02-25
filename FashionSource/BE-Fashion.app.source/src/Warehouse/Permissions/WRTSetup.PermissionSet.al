namespace BeTerna.Fashion.Warehouse;

permissionset 5079471 "WRT - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Receipt, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd,
        tabledata "BET FN Container Type" = RIMD;
}