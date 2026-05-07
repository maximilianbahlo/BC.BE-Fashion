namespace BeTerna.Fashion.EDI;

permissionset 5079332 "EOO - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT ORDERS, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOO - View";
    Permissions =
        tabledata "BET FN OUT ORDERS Header" = Rimd,
        tabledata "BET FN OUT ORDERS Line" = Rimd;
}