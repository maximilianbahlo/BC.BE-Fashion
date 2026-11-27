namespace BeTerna.Fashion.Sales;

permissionset 5079448 "SOP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Sales Order, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Combine Documents Plan." = R,
#pragma warning disable AL0432
        tabledata "BET FN Commission Entry" = R,
        tabledata "BET FN Document Comm Ln Arch" = R,
        tabledata "BET FN Document Commission Ln" = R,
        tabledata "BET FN Posted Document Comm Ln" = R,
#pragma warning restore AL0432
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Order Correction Buffer" = R,
        tabledata "BET FN Order Correction Header" = R,
        tabledata "BET FN Order Correction Line" = R,
        tabledata "BET FN Posting Order Cor Ent" = R,
        tabledata "BET FN Posting Order Cor Hdr" = R,
        tabledata "BET FN Posting Order Cor Ln" = R;
}