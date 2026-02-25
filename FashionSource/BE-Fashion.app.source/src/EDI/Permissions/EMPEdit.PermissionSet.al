namespace BeTerna.Fashion.EDI;

permissionset 5079320 "EMP - Edit"
{
    Assignable = false;
    Access = Public;
    IncludedPermissionSets = "EMP - View";
    Caption = 'BE-terna Fashion EDI Import, Edit';
    Permissions =
        tabledata "BET FN EDI File Browser" = RIMD;
}