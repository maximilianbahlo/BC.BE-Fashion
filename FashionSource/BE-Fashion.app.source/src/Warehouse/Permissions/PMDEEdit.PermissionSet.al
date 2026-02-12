namespace BeTerna.Fashion.Warehouse;

permissionset 5138632 "PMDE - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN MDE, Edit';
    IncludedPermissionSets = "PMDE - View";
    Permissions =
        tabledata "BET FN MDE Cue" = Rimd,
        tabledata "BET FN MDE Control Line" = Rimd,
        tabledata "BET FN MDE Process" = Rimd,
        tabledata "BET FN Picking Carriage Header" = Rimd,
        tabledata "BET FN Picking Carriage Line" = Rimd;
}