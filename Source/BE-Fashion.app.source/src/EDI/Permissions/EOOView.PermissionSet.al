namespace BeTerna.Fashion.EDI;

permissionset 5079331 "EOO - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT ORDERS, View';
    Permissions =
        tabledata "BET FN OUT ORDERS Header" = R,
        tabledata "BET FN OUT ORDERS Line" = R;
}