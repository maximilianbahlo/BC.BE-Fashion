namespace BeTerna.Fashion.Purchase;

permissionset 5079427 "ORP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Order Proposal, Edit';
    IncludedPermissionSets = "ORP - View";
    Permissions =
        tabledata "BET FN Order Proposal Header" = Rimd,
        tabledata "BET FN Order Proposal Line" = Rimd;
}