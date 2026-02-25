namespace BeTerna.Fashion.Purchase;

permissionset 5079435 "MDA-Purch - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Purchase, Setup';
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}