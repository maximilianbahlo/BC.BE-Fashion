namespace BeTerna.Fashion.PDM;

permissionset 5079439 "SDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Style Description, Edit', MaxLength = 30;
    IncludedPermissionSets = "SDM - View";
    Permissions =
        tabledata "BET FN Model Property" = RIMD,
        tabledata "BET FN Property Definition" = RIMD,
        tabledata "BET FN Property Groups" = RIMD,
        tabledata "BET FN Property Text Class" = RIMD,
        tabledata "BET FN Property Text Header" = RIMD,
        tabledata "BET FN Property Text Line" = RIMD;
}