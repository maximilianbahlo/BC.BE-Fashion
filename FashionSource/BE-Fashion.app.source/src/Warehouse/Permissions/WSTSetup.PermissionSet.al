namespace BeTerna.Fashion.Warehouse;

permissionset 5079480 "WST - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Shipment, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = Rimd,
        tabledata "BET FN BE Warehouse Setup" = Rimd;
}