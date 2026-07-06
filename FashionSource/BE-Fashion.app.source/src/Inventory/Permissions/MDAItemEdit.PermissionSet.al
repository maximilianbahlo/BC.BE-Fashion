namespace BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5079217 "MDA-Item - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Item, Edit', MaxLength = 30;
    IncludedPermissionSets = "MDA-Item - View";
    Permissions =
        tabledata "BET FN Brands Assigned" = RIMD,
        tabledata "BET FN Collection Delivery Tms" = RIMD,
        tabledata "BET FN Collection Header" = RIMD,
        tabledata "BET FN Collection Line" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Collection Themes" = RIMD,
#pragma warning restore AL0432
        tabledata "BET FN Colours Assigned" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Correction Entry Item" = R,
#pragma warning restore AL0432
        tabledata "BET FN Country Size Tranln" = RIMD,
        tabledata "BET FN Identification Card" = RIMD,
        tabledata "BET FN Item Category Size Run" = RIMD,
        tabledata "BET FN Item Category Vendor" = RIMD,
        tabledata "BET FN Item Oversizes" = RIMD,
        tabledata "BET FN Lot Detail Line" = RIMD,
        tabledata "BET FN Lot Header" = RIMD,
        tabledata "BET FN Program" = RIMD,
        tabledata "BET FN Programs Assigned" = RIMD,
        tabledata "BET FN Season Colour" = RIMD,
        tabledata "BET FN Size Runs Assigned" = RIMD,
        tabledata "BET FN Sizes Assigned" = RIMD,
        tabledata "BET FN Vendor Colours Assigned" = RIMD;
}
