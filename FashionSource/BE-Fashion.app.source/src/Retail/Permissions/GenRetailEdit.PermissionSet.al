namespace BeTerna.Fashion.Retail;

permissionset 5079237 "Gen-Retail - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Retail, Edit', MaxLength = 30;
    IncludedPermissionSets = "Gen-Retail - View";
    Permissions =
        tabledata "BET FN Sales Area Mgt Cue" = RIMD;
}