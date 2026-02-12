namespace BeTerna.Fashion.PDM;

permissionset 5079439 "SDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Style Description, Edit';
    IncludedPermissionSets = "SDM - View";
    Permissions =
        tabledata "BET FN Model Property" = Rimd,
        tabledata "BET FN Property Definition" = Rimd,
        tabledata "BET FN Property Groups" = Rimd,
        tabledata "BET FN Property Text Class" = Rimd,
        tabledata "BET FN Property Text Header" = Rimd,
        tabledata "BET FN Property Text Line" = Rimd;
}