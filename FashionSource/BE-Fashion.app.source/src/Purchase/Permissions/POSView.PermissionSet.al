namespace BeTerna.Fashion.Purchase;

permissionset 5079436 "POS - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order Split, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Purchase Order Spt Hdr" = R,
        tabledata "BET FN Purchase Order Split Ln" = R,
        tabledata "BET FN Purchase Order Spt Ent" = R;
}