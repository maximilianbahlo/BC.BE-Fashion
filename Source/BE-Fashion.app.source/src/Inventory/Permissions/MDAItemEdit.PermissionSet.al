namespace BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5079217 "MDA-Item - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Item, Edit';
    IncludedPermissionSets = "MDA-Item - View";
    Permissions =
        tabledata "BET FN Brands Assigned" = Rimd,
        tabledata "BET FN Collection Header" = Rimd,
        tabledata "BET FN Collection Line" = Rimd,
        tabledata "BET FN Collection Themes" = Rimd,
        tabledata "BET FN Collection Delivery Tms" = Rimd,
        tabledata "BET FN Program" = Rimd,
        tabledata "BET FN Programs Assigned" = Rimd,
        tabledata "BET FN Colours Assigned" = Rimd,
        tabledata "BET FN Vendor Colours Assigned" = Rimd,
        tabledata "BET FN Identification Card" = Rimd,
        tabledata "BET FN Item Category Size Run" = Rimd,
        tabledata "BET FN Item Category Vendor" = Rimd,
        tabledata "BET FN Correction Entry Item" = Rimd,
        tabledata "BET FN Lot Header" = Rimd,
        tabledata "BET FN Lot Detail Line" = Rimd,
        tabledata "BET FN Season Colour" = Rimd,
        tabledata "BET FN Country Size Tranln" = Rimd,
        tabledata "BET FN Item Oversizes" = Rimd,
        tabledata "BET FN Size Runs Assigned" = Rimd,
        tabledata "BET FN Sizes Assigned" = Rimd;
}