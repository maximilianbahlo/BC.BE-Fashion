namespace BeTerna.Fashion.Retail;

permissionset 5079392 "LSD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Store Distribution, Edit', MaxLength = 30;
    IncludedPermissionSets = "LSD - View";
    Permissions =
        tabledata "BET FN Branch Ranking" = RIMD,
        tabledata "BET FN Branch Ranking Lines" = RIMD,
        tabledata "BET FN Distribution Entry" = Rimd,
        tabledata "BET FN Distribution Hdr Purch" = RIMD,
        tabledata "BET FN Distribution Line Purch" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Shop Class Assgd" = RIMD,
#pragma warning restore AL0432
        tabledata "BET FN Shop Class Assigned" = RIMD,
        tabledata "BET FN Shop Classification" = RIMD;
}