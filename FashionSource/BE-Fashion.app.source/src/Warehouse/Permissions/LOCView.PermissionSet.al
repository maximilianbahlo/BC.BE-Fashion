namespace BeTerna.Fashion.Warehouse;

permissionset 5079466 "LOC - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Log. Correction, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Logistic Correction Hdr" = R,
        tabledata "BET FN Logistic Correction Ln" = R,
        tabledata "BET FN Posted Logistic Cor Hdr" = R,
        tabledata "BET FN Posted Logistic Cor Ln" = R;
}