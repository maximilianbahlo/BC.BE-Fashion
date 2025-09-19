namespace BeTerna.Fashion.EDI;

permissionset 5079306 "EXP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion EDI Export, Edit';
    IncludedPermissionSets = "EXP - View";
    Permissions =
        tabledata "BET FN EDI Export Entry" = RIMD,
        tabledata "BET FN EDI Export Handler" = Rimd,
        tabledata "BET FN EDI Export Header" = Rimd,
        tabledata "BET FN EDI Export Line" = Rimd;
}