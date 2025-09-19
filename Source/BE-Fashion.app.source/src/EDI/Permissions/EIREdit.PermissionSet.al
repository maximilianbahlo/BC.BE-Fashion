namespace BeTerna.Fashion.EDI;

permissionset 5079336 "EIR - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN ORDRSP, Edit';
    IncludedPermissionSets = "EIR - View";
    Permissions =
        tabledata "BET FN IN ORDRSP Header" = RIMD,
        tabledata "BET FN IN ORDRSP Line" = RIMD,
        tabledata "BET FN IN ORDRSP Hdr Archive" = Rimd,
        tabledata "BET FN IN ORDRSP Line Archive" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}