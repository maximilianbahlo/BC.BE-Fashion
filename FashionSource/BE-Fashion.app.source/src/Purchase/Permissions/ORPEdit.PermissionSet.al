namespace BeTerna.Fashion.Purchase;

permissionset 5079427 "ORP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Order Proposal, Edit', MaxLength = 30;
    IncludedPermissionSets = "ORP - View";
    Permissions =
        tabledata "BET FN Order Proposal Header" = RIMD,
        tabledata "BET FN Order Proposal Line" = RIMD;
}