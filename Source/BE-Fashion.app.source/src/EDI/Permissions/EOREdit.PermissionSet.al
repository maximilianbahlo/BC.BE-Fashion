namespace BeTerna.Fashion.EDI;

permissionset 5079339 "EOR - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT ORDRSP, Edit';
    IncludedPermissionSets = "EOR - View";
    Permissions =
        tabledata "BET FN OUT ORDRSP Header" = Rimd,
        tabledata "BET FN OUT ORDRSP Line" = Rimd;
}