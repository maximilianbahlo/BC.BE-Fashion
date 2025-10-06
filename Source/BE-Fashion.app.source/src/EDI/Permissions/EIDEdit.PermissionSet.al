namespace BeTerna.Fashion.EDI;

permissionset 5079317 "EID - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN DESADV, Edit';
    IncludedPermissionSets = "EID - View";
    Permissions =
        tabledata "BET FN IN DESADV Cor Prot" = Rimd,
        tabledata "BET FN IN DESADV Header" = RIMD,
        tabledata "BET FN IN DESADV Line" = RIMD,
        tabledata "BET FN IN DESADV Header Arch" = Rimd,
        tabledata "BET FN IN DESADV Line Arch" = Rimd,
        tabledata "BET FN VERPAC Line" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}