namespace BeTerna.Fashion.Sales;

permissionset 5079448 "SOP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Sales Order, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Sales Line Matrix" = R,
        tabledata "BET FN Combine Documents Plan." = R,
        tabledata "BET FN Order Correction Header" = R,
        tabledata "BET FN Order Correction Line" = R,
        tabledata "BET FN Order Correction Buffer" = R,
        tabledata "BET FN Posting Order Cor Hdr" = R,
        tabledata "BET FN Posting Order Cor Ln" = R,
        tabledata "BET FN Posting Order Cor Ent" = R,
        tabledata "BET FN Document Commission Ln" = R,
        tabledata "BET FN Document Comm Ln Arch" = R,
        tabledata "BET FN Posted Document Comm Ln" = R,
        tabledata "BET FN Commission Entry" = R;
}