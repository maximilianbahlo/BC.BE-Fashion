namespace BeTerna.Fashion.Warehouse;

permissionset 5079287 "Gen-Whse - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Gen. Warehouse, View';
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN Logistician Cue" = R;
}