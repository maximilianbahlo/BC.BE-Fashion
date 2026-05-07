namespace BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5079218 "MDA-Item - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Item, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Brand" = RIMD,
        tabledata "BET FN Colour" = RIMD,
        tabledata "BET FN Statistic Colour" = RIMD,
        tabledata "BET FN Division" = RIMD,
        tabledata "BET FN Main Waregroup" = RIMD,
        tabledata "BET FN Label Type" = RIMD,
        tabledata "BET FN Season" = RIMD,
        tabledata "BET FN Country Size Tranln" = RIMD,
        tabledata "BET FN Size Run Group" = RIMD,
        tabledata "BET FN Size Runs Total" = RIMD,
        tabledata "BET FN Sizes Total" = RIMD,
        tabledata "BET FN Target Group" = RIMD,
        tabledata "Default Lot Header" = RIMD,
        tabledata "Default Lot Detail Line" = RIMD,
        tabledata "Default Lot Line" = RIMD;
}