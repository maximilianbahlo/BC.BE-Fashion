namespace BeTerna.Fashion.EDI;

permissionset 5079338 "EOR - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT ORDRSP, View';
    Permissions =
        tabledata "BET FN OUT ORDRSP Header" = R,
        tabledata "BET FN OUT ORDRSP Line" = R;
}