namespace BeTerna.Fashion.Warehouse;

permissionset 5079480 "WST - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Whse. Shipment, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMD,
        tabledata "BET FN BE Warehouse Setup" = RIMD;
}