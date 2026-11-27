namespace BeTerna.Fashion.Sales;

permissionset 5079449 "SOP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order, Edit', MaxLength = 30;
    IncludedPermissionSets = "SOP - View";
    Permissions =
        tabledata "BET FN Combine Documents Plan." = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Commission Entry" = Rimd,
        tabledata "BET FN Document Comm Ln Arch" = Rimd,
        tabledata "BET FN Document Commission Ln" = Rimd,
        tabledata "BET FN Posted Document Comm Ln" = Rimd,
#pragma warning restore AL0432
        tabledata "BET FN Order Correction Buffer" = RIMD,
        tabledata "BET FN Order Correction Header" = RIMD,
        tabledata "BET FN Order Correction Line" = RIMD,
        tabledata "BET FN Posting Order Cor Ent" = Rimd,
        tabledata "BET FN Posting Order Cor Hdr" = Rimd,
        tabledata "BET FN Posting Order Cor Ln" = Rimd;
}