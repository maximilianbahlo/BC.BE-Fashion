namespace BeTerna.Fashion.PDM;

permissionset 5079267 "FN PDM - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN PDM, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN PDM - View",
        "Gen-PDM - Edit",
        "MDA-PDM - Edit",
        "MPD - Edit",
        "MPM - Edit",
        "SDM - Edit";
}