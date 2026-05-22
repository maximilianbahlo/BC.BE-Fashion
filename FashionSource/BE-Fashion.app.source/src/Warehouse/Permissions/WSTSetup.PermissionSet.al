namespace BeTerna.Fashion.Warehouse;

permissionset 5079480 "WST - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Whse. Shipment, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = RIMd,
        tabledata "BET FN Fashion Setup" = RIMd;
}