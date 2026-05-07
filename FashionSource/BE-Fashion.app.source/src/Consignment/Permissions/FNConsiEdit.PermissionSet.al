namespace BeTerna.Fashion.Consignment;

permissionset 5079243 "FN Consi - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Cosignment, Edit', MaxLength = 30;
    IncludedPermissionSets = "FN Consi - View";
    Permissions =
        tabledata "BET FN Cons. Cleanup Entry" = RIM,
        tabledata "BET FN Consignment Invoice Ent" = RIM;
}