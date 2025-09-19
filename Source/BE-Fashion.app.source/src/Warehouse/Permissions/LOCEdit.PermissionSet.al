namespace BeTerna.Fashion.Warehouse;

permissionset 5079467 "LOC - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Log. Correction, Edit';
    IncludedPermissionSets = "LOC - View";
    Permissions =
        tabledata "BET FN Logistic Correction Hdr" = RIMD,
        tabledata "BET FN Logistic Correction Ln" = RIMD,
        tabledata "BET FN Posted Logistic Cor Hdr" = Rimd,
        tabledata "BET FN Posted Logistic Cor Ln" = Rimd;
}