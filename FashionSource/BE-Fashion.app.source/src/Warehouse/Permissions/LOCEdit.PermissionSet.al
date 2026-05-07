namespace BeTerna.Fashion.Warehouse;

permissionset 5079467 "LOC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Log. Correction, Edit', MaxLength = 30;
    IncludedPermissionSets = "LOC - View";
    Permissions =
        tabledata "BET FN Logistic Correction Hdr" = RIMD,
        tabledata "BET FN Logistic Correction Ln" = RIMD,
        tabledata "BET FN Posted Logistic Cor Hdr" = Rimd,
        tabledata "BET FN Posted Logistic Cor Ln" = Rimd;
}