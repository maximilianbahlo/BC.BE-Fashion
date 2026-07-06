namespace BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5079216 "MDA-Item - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Item, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Brand" = R,
        tabledata "BET FN Brands Assigned" = R,
        tabledata "BET FN Collection Delivery Tms" = R,
        tabledata "BET FN Collection Header" = R,
        tabledata "BET FN Collection Line" = R,
#pragma warning disable AL0432
        tabledata "BET FN Collection Themes" = R,
#pragma warning restore AL0432
        tabledata "BET FN Colour" = R,
        tabledata "BET FN Colours Assigned" = R,
#pragma warning disable AL0432
        tabledata "BET FN Correction Entry Item" = R,
#pragma warning restore AL0432
        tabledata "BET FN Country Size Tranln" = R,
        tabledata "BET FN Division" = R,
        tabledata "BET FN Identification Card" = R,
        tabledata "BET FN Item Category Size Run" = R,
        tabledata "BET FN Item Category Vendor" = R,
        tabledata "BET FN Item Oversizes" = R,
        tabledata "BET FN Label Type" = R,
        tabledata "BET FN Lot Detail Line" = R,
        tabledata "BET FN Lot Header" = R,
        tabledata "BET FN Main Waregroup" = R,
        tabledata "BET FN Program" = R,
        tabledata "BET FN Programs Assigned" = R,
        tabledata "BET FN Season" = R,
        tabledata "BET FN Season Colour" = R,
        tabledata "BET FN Size Run Group" = R,
        tabledata "BET FN Size Runs Assigned" = R,
        tabledata "BET FN Size Runs Total" = R,
        tabledata "BET FN Sizes Assigned" = R,
        tabledata "BET FN Sizes Total" = R,
        tabledata "BET FN Statistic Colour" = R,
        tabledata "BET FN Target Group" = R,
        tabledata "BET FN Vendor Colours Assigned" = R,
        tabledata "Default Lot Detail Line" = R,
        tabledata "Default Lot Header" = R,
        tabledata "Default Lot Line" = R;
}
