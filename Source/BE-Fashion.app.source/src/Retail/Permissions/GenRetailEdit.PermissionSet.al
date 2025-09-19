namespace BeTerna.Fashion.Retail;

permissionset 5079237 "Gen-Retail - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Retail, Edit';
    IncludedPermissionSets = "Gen-Retail - View";
    Permissions =
        tabledata "BET FN Sales Area Mgt Cue" = RIMD;
}