namespace BeTerna.Fashion.EDI;

permissionset 5079317 "EID - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN DESADV, Edit', MaxLength = 30;
    IncludedPermissionSets = "EID - View";
    Permissions =
        tabledata "BET FN IN DESADV Cor Prot" = Rimd,
        tabledata "BET FN IN DESADV Header" = RiMd,
        tabledata "BET FN IN DESADV Line" = RiMd,
        tabledata "BET FN IN DESADV Header Arch" = Rimd,
        tabledata "BET FN IN DESADV Line Arch" = Rimd,
        tabledata "BET FN VERPAC Line" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}