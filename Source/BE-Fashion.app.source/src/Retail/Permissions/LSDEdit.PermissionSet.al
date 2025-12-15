namespace BeTerna.Fashion.Retail;

permissionset 5079392 "LSD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Store Distribution, Edit';
    IncludedPermissionSets = "LSD - View";
    Permissions =
        tabledata "BET FN Distribution Entry" = Rimd,
        tabledata "BET FN Distribution Hdr Purch" = Rimd,
        tabledata "BET FN Distribution Line Purch" = Rimd,
        tabledata "BET FN Branch Ranking" = Rimd,
        tabledata "BET FN Branch Ranking Lines" = Rimd,
        tabledata "BET FN Shop Classification" = Rimd,
        tabledata "BET FN Shop Class Assgd" = Rimd;
}