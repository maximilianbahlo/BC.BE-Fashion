namespace BeTerna.Fashion.Purchase;

permissionset 5079434 "MDA-Purch - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Purchase, Edit';
    IncludedPermissionSets = "MDA-Purch - View";
    Permissions =
        tabledata "BET FN Vendor Colour" = RIMD,
        tabledata "BET FN Vendor Oversizes" = RIMD,
        tabledata "BET FN Supplier Condition" = RIMD,
        tabledata "BET FN Agencies Assigned" = RIMD,
        tabledata "BET FN Factories Assigned" = RIMD;
}