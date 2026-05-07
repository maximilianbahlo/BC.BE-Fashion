namespace BeTerna.Fashion.EDI;

permissionset 5079316 "EID - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN DESADV, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IN DESADV Cor Prot" = R,
        tabledata "BET FN IN DESADV Header" = R,
        tabledata "BET FN IN DESADV Line" = R,
        tabledata "BET FN IN DESADV Header Arch" = R,
        tabledata "BET FN IN DESADV Line Arch" = R;
}