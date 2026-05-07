namespace BeTerna.Fashion.EDI;

permissionset 5079320 "EMP - Edit"
{
    Assignable = false;
    Access = Public;
    IncludedPermissionSets = "EMP - View";
    Caption = 'FN EDI Import, Edit', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI File Browser" = RIMD;
}