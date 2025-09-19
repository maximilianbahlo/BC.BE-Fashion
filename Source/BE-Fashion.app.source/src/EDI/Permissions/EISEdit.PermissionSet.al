namespace BeTerna.Fashion.EDI;

permissionset 5079348 "EIS - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN SLSRPT, Edit';
    IncludedPermissionSets = "EIS - View";
    Permissions =
        tabledata "BET FN IN SLSRPT Header" = RIMD,
        tabledata "BET FN IN SLSRPT Line" = RIMD,
        tabledata "BET FN IN SLSRPT Header Arch" = Rimd,
        tabledata "BET FN IN SLSRPT Line Archive" = Rimd,
        tabledata "BET FN IN SLSRPT Statistic Ent" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}