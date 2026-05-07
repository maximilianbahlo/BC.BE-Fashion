namespace BeTerna.Fashion.EDI;

permissionset 5079347 "EIS - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN SLSRPT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IN SLSRPT Header" = R,
        tabledata "BET FN IN SLSRPT Line" = R,
        tabledata "BET FN IN SLSRPT Header Arch" = R,
        tabledata "BET FN IN SLSRPT Line Archive" = R,
        tabledata "BET FN IN SLSRPT Statistic Ent" = R;
}