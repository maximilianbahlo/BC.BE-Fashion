namespace BeTerna.Fashion.EDI;

permissionset 5079335 "EIR - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN IN ORDRSP, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IN ORDRSP Header" = R,
        tabledata "BET FN IN ORDRSP Line" = R,
        tabledata "BET FN IN ORDRSP Hdr Archive" = R,
        tabledata "BET FN IN ORDRSP Line Archive" = R;
}