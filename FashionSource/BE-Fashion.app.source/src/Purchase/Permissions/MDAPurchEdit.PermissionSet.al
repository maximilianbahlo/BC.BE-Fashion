namespace BeTerna.Fashion.Purchase;

permissionset 5079434 "MDA-Purch - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Purchase, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Purch - View";
    Permissions =
        tabledata "BET FN Agencies Assigned" = RIMD,
        tabledata "BET FN Factories Assigned" = RIMD,
        tabledata "BET FN Supplier Condition" = RIMD,
        tabledata "BET FN Vendor Colour" = RIMD,
        tabledata "BET FN Vendor Oversizes" = RIMD;
}