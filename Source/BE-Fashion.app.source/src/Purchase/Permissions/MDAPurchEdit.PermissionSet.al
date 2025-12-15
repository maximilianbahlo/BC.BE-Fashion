namespace BeTerna.Fashion.Purchase;

permissionset 5079434 "MDA-Purch - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Purchase, Edit';
    IncludedPermissionSets = "MDA-Purch - View";
    Permissions =
        tabledata "BET FN Vendor Colour" = Rimd,
        tabledata "BET FN Vendor Oversizes" = Rimd,
        tabledata "BET FN Supplier Condition" = Rimd,
        tabledata "BET FN Agencies Assigned" = Rimd,
        tabledata "BET FN Factories Assigned" = Rimd;
}