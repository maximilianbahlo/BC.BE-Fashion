namespace BeTerna.Fashion.EDI;

permissionset 5079339 "EOR - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT ORDRSP, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOR - View";
    Permissions =
        tabledata "BET FN OUT ORDRSP Header" = Rimd,
        tabledata "BET FN OUT ORDRSP Line" = Rimd;
}