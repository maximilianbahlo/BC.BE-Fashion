namespace BeTerna.Fashion.EDI;

permissionset 5079332 "EOO - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT ORDERS, Edit';
    IncludedPermissionSets = "EOO - View";
    Permissions =
        tabledata "BET FN OUT ORDERS Header" = Rimd,
        tabledata "BET FN OUT ORDERS Line" = Rimd;
}