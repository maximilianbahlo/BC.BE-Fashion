namespace BeTerna.Fashion.Retail;

permissionset 5079388 "IRE - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Item Request, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Item Request Head Arch" = R,
        tabledata "BET FN Item Request Header" = R,
        tabledata "BET FN Item Request Line" = R,
        tabledata "BET FN Item Request Line Arch" = R,
        tabledata "BET FN Item Request Setup" = R,
        tabledata "BET FN Trans Order Rejection" = R;
}