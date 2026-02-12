namespace BeTerna.Fashion.EDI;

permissionset 5079285 "Gen-EDI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion EDI General, Edit';
    IncludedPermissionSets =
        "Gen-EDI - View";
    Permissions =
        tabledata "BET FN EDI Cue" = Rimd,
        tabledata "BET FN EDI Brand Conversion" = Rimd,
        tabledata "BET FN EDI Colour Conversion" = Rimd,
        tabledata "BET FN EDI Item Category Con" = Rimd,
        tabledata "BET FN EDI Season Conversion" = Rimd,
        tabledata "BET FN EDI Size Conversion" = Rimd,
        tabledata "BET FN EDI Charge Sign" = Rimd,
        tabledata "BET FN EDI Error Codes Assgd" = Rimd,
        tabledata "BET FN EDI Event Journal" = Rimd,
        tabledata "BET FN EDI Partner" = Rimd,
        tabledata "BET FN EDI Partner Order Type" = Rimd,
        tabledata "BET FN EDI Partner Season Conv" = Rimd,
        tabledata "BET FN EDI Ptnr ItemHrchyConv" = Rimd,
        tabledata "BET FN EDI Ptnr ProdGrConv" = Rimd,
        tabledata "BET FN GLN" = Rimd,
        tabledata "BET FN GLN Participants" = Rimd;
}