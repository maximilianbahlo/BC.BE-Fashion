namespace BeTerna.Fashion.EDI;

permissionset 5079348 "EIS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN SLSRPT, Edit', MaxLength = 30;
    IncludedPermissionSets = "EIS - View";
    Permissions =
        tabledata "BET FN IN SLSRPT Header" = Rimd,
        tabledata "BET FN IN SLSRPT Line" = Rimd,
        tabledata "BET FN IN SLSRPT Header Arch" = Rimd,
        tabledata "BET FN IN SLSRPT Line Archive" = Rimd,
        tabledata "BET FN IN SLSRPT Statistic Ent" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}