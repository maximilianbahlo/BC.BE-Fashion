namespace BeTerna.Fashion.Purchase;

permissionset 5079432 "POP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Purchase Order, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Purchase Line Matrix" = R;
}