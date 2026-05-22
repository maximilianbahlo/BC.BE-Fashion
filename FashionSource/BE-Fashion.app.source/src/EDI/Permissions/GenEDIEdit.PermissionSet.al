namespace BeTerna.Fashion.EDI;

permissionset 5079285 "Gen-EDI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN EDI General, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-EDI - View";
    Permissions =
        tabledata "BET FN EDI Brand Conversion" = RIMD,
        tabledata "BET FN EDI Charge Sign" = RIMD,
        tabledata "BET FN EDI Colour Conversion" = RIMD,
        tabledata "BET FN EDI Cue" = RIMD,
        tabledata "BET FN EDI Error Codes Assgd" = Rimd,
        tabledata "BET FN EDI Event Journal" = Rimd,
        tabledata "BET FN EDI Item Category Con" = RIMD,
        tabledata "BET FN EDI Partner" = RIMD,
        tabledata "BET FN EDI Partner Order Type" = RIMD,
        tabledata "BET FN EDI Partner Season Conv" = RIMD,
        tabledata "BET FN EDI Ptnr ItemHrchyConv" = RIMD,
        tabledata "BET FN EDI Ptnr ProdGrConv" = RIMD,
        tabledata "BET FN EDI Season Conversion" = RIMD,
        tabledata "BET FN EDI Size Conversion" = RIMD,
        tabledata "BET FN GLN" = RIMD,
        tabledata "BET FN GLN Participants" = RIMD;
}