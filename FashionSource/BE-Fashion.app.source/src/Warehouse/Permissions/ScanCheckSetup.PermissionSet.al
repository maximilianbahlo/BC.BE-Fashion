namespace BeTerna.Fashion.Warehouse;

permissionset 5079498 "ScanCheck - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Scan Check, Setup';
    Permissions =
        tabledata "BET FN Scan Check Source Table" = Rimd,
        tabledata "BET FN Mob Storemanager Setup" = Rimd;
}