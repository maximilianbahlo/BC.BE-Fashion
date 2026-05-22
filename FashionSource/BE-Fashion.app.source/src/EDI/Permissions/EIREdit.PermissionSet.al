namespace BeTerna.Fashion.EDI;

permissionset 5079336 "EIR - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN ORDRSP, Edit', MaxLength = 30;
    IncludedPermissionSets = "EIR - View";
    Permissions =
        tabledata "BET FN EDI Error Codes  Arch" = Rimd,
        tabledata "BET FN IN ORDRSP Hdr Archive" = Rimd,
        tabledata "BET FN IN ORDRSP Header" = Rimd,
        tabledata "BET FN IN ORDRSP Line" = Rimd,
        tabledata "BET FN IN ORDRSP Line Archive" = Rimd;
}