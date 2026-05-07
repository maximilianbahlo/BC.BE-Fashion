namespace BeTerna.Fashion.EDI;

permissionset 5079331 "EOO - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT ORDERS, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT ORDERS Header" = R,
        tabledata "BET FN OUT ORDERS Line" = R;
}