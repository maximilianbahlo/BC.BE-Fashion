namespace BeTerna.Fashion.Retail;

permissionset 5079386 "PBP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Pullback Store, Edit', MaxLength = 30;
    IncludedPermissionSets = "PBP - View";
    Permissions =
        tabledata "BET FN Pull Back Scan Request" = RM;
}