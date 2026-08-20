namespace BeTerna.Fashion.Retail;

permissionset 5079391 "LSD - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Store Distribution, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Branch Ranking" = R,
        tabledata "BET FN Branch Ranking Lines" = R,
        tabledata "BET FN Distribution Entry" = R,
        tabledata "BET FN Distribution Hdr Purch" = R,
        tabledata "BET FN Distribution Line Purch" = R,
#pragma warning disable AL0432
        tabledata "BET FN Shop Class Assgd" = R,
#pragma warning restore AL0432
        tabledata "BET FN Shop Class Assigned" = R,
        tabledata "BET FN Shop Classification" = R;
}