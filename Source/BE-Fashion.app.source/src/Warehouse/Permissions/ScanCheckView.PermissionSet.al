namespace BeTerna.Fashion.Warehouse;

permissionset 5079496 "ScanCheck - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Scan Check, View';
    Permissions =
        tabledata "BET FN Scan Check Source Table" = R,
        tabledata "BET FN Mob Storemanager Setup" = R,
        tabledata "BET FN Scan Check Header" = R,
        tabledata "BET FN Scan Check Line" = R;
}