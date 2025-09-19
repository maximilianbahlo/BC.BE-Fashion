namespace BeTerna.Fashion.PDM;

permissionset 5079291 "Gen-PDM - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General PDM, Edit';
    IncludedPermissionSets = "Gen-PDM - View";
    Permissions =
        tabledata "BET FN PDM Cue" = RIMD,
        tabledata "BET FN Product Planning" = RIMD;
}