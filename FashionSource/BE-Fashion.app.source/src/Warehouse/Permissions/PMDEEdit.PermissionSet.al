namespace BeTerna.Fashion.Warehouse;

permissionset 5138632 "PMDE - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN MDE, Edit', MaxLength = 30;
    IncludedPermissionSets = "PMDE - View";
    Permissions =
        tabledata "BET FN MDE Control Line" = Rimd,
        tabledata "BET FN MDE Cue" = RIMD,
        tabledata "BET FN MDE Process" = RIMD,
        tabledata "BET FN Picking Carriage Header" = RIMD,
        tabledata "BET FN Picking Carriage Line" = RIMD;
}