namespace BeTerna.Fashion.Sales;

permissionset 5079449 "SOP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Order, Edit';
    IncludedPermissionSets = "SOP - View";
    Permissions =
        tabledata "BET FN Sales Line Matrix" = RIMD,
        tabledata "BET FN Combine Documents Plan." = RIMD,
        tabledata "BET FN Order Correction Header" = RIMD,
        tabledata "BET FN Order Correction Line" = RIMD,
        tabledata "BET FN Order Correction Buffer" = RIMD,
        tabledata "BET FN Posting Order Cor Hdr" = Rimd,
        tabledata "BET FN Posting Order Cor Ln" = Rimd,
        tabledata "BET FN Posting Order Cor Ent" = Rimd,
        tabledata "BET FN Document Commission Ln" = RIMD,
        tabledata "BET FN Document Comm Ln Arch" = Rimd,
        tabledata "BET FN Posted Document Comm Ln" = Rimd,
        tabledata "BET FN Commission Entry" = Rimd;
}