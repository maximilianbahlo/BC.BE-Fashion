namespace BeTerna.Fashion.EDI;

permissionset 5079311 "EII - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN INVRPT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI Ptnr INVRPT Doc Typ" = R,
        tabledata "BET FN IN INVRPT Header" = R,
        tabledata "BET FN IN INVRPT Header Arch" = R,
        tabledata "BET FN IN INVRPT Line" = R,
        tabledata "BET FN IN INVRPT Line Archive" = R;
}