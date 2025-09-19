namespace BeTerna.Fashion.Warehouse;

permissionset 5079499 "PMDE - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN MDE, View';
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN MDE Cue" = R,
        tabledata "BET FN MDE Control Line" = R,
        tabledata "BET FN MDE Process" = R,
        tabledata "BET FN Picking Carriage Header" = R,
        tabledata "BET FN Picking Carriage Line" = R;
}