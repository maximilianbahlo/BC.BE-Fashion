namespace BeTerna.Fashion.Sales;

permissionset 5079449 "SOP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order, Edit';
    IncludedPermissionSets = "SOP - View";
    Permissions =
        tabledata "BET FN Combine Documents Plan." = Rimd,
        tabledata "BET FN Order Correction Header" = Rimd,
        tabledata "BET FN Order Correction Line" = Rimd,
        tabledata "BET FN Order Correction Buffer" = Rimd,
        tabledata "BET FN Posting Order Cor Hdr" = Rimd,
        tabledata "BET FN Posting Order Cor Ln" = Rimd,
        tabledata "BET FN Posting Order Cor Ent" = Rimd,
        tabledata "BET FN Document Commission Ln" = Rimd,
        tabledata "BET FN Document Comm Ln Arch" = Rimd,
        tabledata "BET FN Posted Document Comm Ln" = Rimd,
        tabledata "BET FN Commission Entry" = Rimd;
}