namespace BeTerna.Fashion.Inventory;
using BeTerna.Fashion.Inventory.Lot.Document;

permissionset 5079218 "MDA-Item - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Master Data Item, Setup';
    Permissions =
        tabledata "BET FN Brand" = Rimd,
        tabledata "BET FN Colour" = Rimd,
        tabledata "BET FN Statistic Colour" = Rimd,
        tabledata "BET FN Division" = Rimd,
        tabledata "BET FN Main Waregroup" = Rimd,
        tabledata "BET FN Label Type" = Rimd,
        tabledata "BET FN Season" = Rimd,
        tabledata "BET FN Country Size Tranln" = Rimd,
        tabledata "BET FN Size Run Group" = Rimd,
        tabledata "BET FN Size Runs Total" = Rimd,
        tabledata "BET FN Sizes Total" = Rimd,
        tabledata "BET FN Target Group" = Rimd,
        tabledata "Default Lot Header" = Rimd,
        tabledata "Default Lot Detail Line" = Rimd,
        tabledata "Default Lot Line" = Rimd;
}