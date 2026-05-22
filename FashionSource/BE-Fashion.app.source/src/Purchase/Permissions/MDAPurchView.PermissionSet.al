namespace BeTerna.Fashion.Purchase;

permissionset 5079365 "MDA-Purch - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Purchase, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Agencies Assigned" = R,
        tabledata "BET FN Factories Assigned" = R,
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Supplier Condition" = R,
        tabledata "BET FN Vendor Colour" = R,
        tabledata "BET FN Vendor Oversizes" = R;
}