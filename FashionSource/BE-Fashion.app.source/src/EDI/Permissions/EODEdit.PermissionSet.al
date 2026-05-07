namespace BeTerna.Fashion.EDI;

permissionset 5079315 "EOD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT DESADV, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOD - View";
    Permissions =
        tabledata "BET FN VERPAC Line" = Rimd,
        tabledata "BET FN OUT DESADV Header" = Rimd,
        tabledata "BET FN OUT DESADV Line" = Rimd;
}