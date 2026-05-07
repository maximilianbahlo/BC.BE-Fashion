namespace BeTerna.Fashion.Warehouse;

permissionset 5079498 "ScanCheck - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Scan Check, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Scan Check Source Table" = RIMD,
        tabledata "BET FN Mob Storemanager Setup" = RIMD;
}