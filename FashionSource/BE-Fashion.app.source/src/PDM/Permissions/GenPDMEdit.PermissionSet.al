namespace BeTerna.Fashion.PDM;

permissionset 5079291 "Gen-PDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General PDM, Edit';
    IncludedPermissionSets = "Gen-PDM - View";
    Permissions =
        tabledata "BET FN PDM Cue" = Rimd,
        tabledata "BET FN Product Planning" = Rimd;
}