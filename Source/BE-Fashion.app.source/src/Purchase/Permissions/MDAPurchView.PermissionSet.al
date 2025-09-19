namespace BeTerna.Fashion.Purchase;

permissionset 5079365 "MDA-Purch - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Master Data Purchase, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Vendor Colour" = R,
        tabledata "BET FN Vendor Oversizes" = R,
        tabledata "BET FN Supplier Condition" = R,
        tabledata "BET FN Agencies Assigned" = R,
        tabledata "BET FN Factories Assigned" = R;
}