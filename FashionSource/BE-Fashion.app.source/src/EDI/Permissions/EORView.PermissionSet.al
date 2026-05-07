namespace BeTerna.Fashion.EDI;

permissionset 5079338 "EOR - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT ORDRSP, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT ORDRSP Header" = R,
        tabledata "BET FN OUT ORDRSP Line" = R;
}