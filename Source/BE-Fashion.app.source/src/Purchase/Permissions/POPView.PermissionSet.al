namespace BeTerna.Fashion.Purchase;

permissionset 5079432 "POP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Purchase Order, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Purchase Line Matrix" = R;
}