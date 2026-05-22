namespace BeTerna.Fashion.EDI;

permissionset 5079284 "Gen-EDI - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN EDI General, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI Brand Conversion" = R,
        tabledata "BET FN EDI Charge Sign" = R,
        tabledata "BET FN EDI Colour Conversion" = R,
        tabledata "BET FN EDI Cue" = R,
        tabledata "BET FN EDI Error Codes" = R,
        tabledata "BET FN EDI Error Codes  Arch" = R,
        tabledata "BET FN EDI Error Codes Assgd" = R,
        tabledata "BET FN EDI Error Codes Setup" = R,
        tabledata "BET FN EDI Event Journal" = R,
        tabledata "BET FN EDI Item Category Con" = R,
        tabledata "BET FN EDI Partner" = R,
        tabledata "BET FN EDI Partner Order Type" = R,
        tabledata "BET FN EDI Partner Season Conv" = R,
        tabledata "BET FN EDI Ptnr ItemHrchyConv" = R,
        tabledata "BET FN EDI Ptnr ProdGrConv" = R,
        tabledata "BET FN EDI Season Conversion" = R,
        tabledata "BET FN EDI Setup" = R,
        tabledata "BET FN EDI Size Conversion" = R,
        tabledata "BET FN GLN" = R,
        tabledata "BET FN GLN Participants" = R,
        tabledata "BET FN IN EDI Message Setup" = R;
}