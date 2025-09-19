namespace BeTerna.Fashion.Purchase;

permissionset 5079436 "POS - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Purchase Order Split, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Purchase Order Spt Hdr" = R,
        tabledata "BET FN Purchase Order Split Ln" = R,
        tabledata "BET FN Purchase Order Spt Ent" = R;
}