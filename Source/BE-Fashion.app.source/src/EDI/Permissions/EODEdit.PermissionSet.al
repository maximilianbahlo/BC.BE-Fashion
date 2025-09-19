namespace BeTerna.Fashion.EDI;

permissionset 5079315 "EOD - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT DESADV, Edit';
    IncludedPermissionSets = "EOD - View";
    Permissions =
        tabledata "BET FN VERPAC Line" = Rimd,
        tabledata "BET FN OUT DESADV Header" = Rimd,
        tabledata "BET FN OUT DESADV Line" = Rimd;
}