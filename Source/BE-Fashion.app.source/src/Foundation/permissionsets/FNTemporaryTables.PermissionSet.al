namespace BeTerna.Fashion.Foundation;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5138666 "FN Temporary Tables"
{
    Assignable = false;
    Access = Internal;
    Permissions =
        tabledata "BET FN Advanced Inventory Info" = RIMD,
        tabledata "BET FN Availability Date Buf" = RIMD,
        tabledata "BET FN Colour Entry Buffer" = RIMD,
        tabledata "BET FN Cost Of BOM" = RIMD,
        tabledata "BET FN Create Variants" = RIMD,
        tabledata "BET FN Customer Search" = RIMD,
        tabledata "BET FN Document Search" = RIMD,
        tabledata "BET FN Event Subscription Buf" = RIMD,
        tabledata "BET FN Ext. Doc. Stat. Buffer" = RIMD,
        tabledata "BET FN Generic Matrix" = RIMD,
        tabledata "BET FN In Season Ctrlg Mtx" = RIMD,
        tabledata "BET FN In Season Loc Cont Mtx" = RIMD,
        tabledata "BET FN Inventory Val. Buffer" = RIMD,
        tabledata "BET FN Item Search" = RIMD,
        tabledata "BET FN Item Variant Stats Buf" = RIMD,
        tabledata "BET FN Lot Line" = RIMD,
        tabledata "BET FN Matrix Buffer" = RIMD,
        tabledata "BET FN Prod BOM Mtx Buf" = RIMD,
        tabledata "BET FN Receipt Difference Buf" = RIMD,
        tabledata "BET FN Related Customers Buf" = RIMD,
        tabledata "BET FN Related Items Buffer" = RIMD,
        tabledata "BET FN Related Sales Order Buf" = RIMD,
        tabledata "BET FN Required Components" = RIMD,
        tabledata "BET FN Temporary Phys Invt Dev" = RIMD,
        tabledata "BET FN Picking Prop Qty Buf" = RIMD,
        tabledata "BET FN Sales Order Statistic" = RIMD,
        tabledata "BET FN Sales Ords Shp Stats" = RIMD,
        tabledata "BET FN Sales Ord Shp Stats Dtl" = RIMD,
        tabledata "BET FN Customer Structure Buf" = RIMD,
        tabledata "BET FN Planning Ent Info Temp" = RIMD,
        tabledata "BET FN Loc Attr Value Select" = RIMD,
        tabledata "BET FN Loc Attr Filter Buffer" = RIMD;
}