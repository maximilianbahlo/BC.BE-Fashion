namespace BeTerna.Fashion.PDM;

permissionset 5079266 "FN PDM - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN PDM, View', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-PDM - View",
        "MDA-PDM - View",
        "MPD - View",
        "MPM - View",
        "SDM - View";
}