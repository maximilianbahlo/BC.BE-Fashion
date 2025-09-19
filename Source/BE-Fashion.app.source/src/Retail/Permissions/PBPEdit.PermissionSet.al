namespace BeTerna.Fashion.Retail;

permissionset 5079386 "PBP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Pullback Store, Edit';
    IncludedPermissionSets = "PBP - View";
    Permissions =
        tabledata "BET FN Pull Back Scan Request" = RM;
}