namespace BeTerna.Fashion.Inventory;

permissionset 5079401 "IVA - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Valuation, Edit';
    IncludedPermissionSets = "IVA - View";
    Permissions =
        tabledata "BET FN Inventory Val. Header" = Rimd,
        tabledata "BET FN Inventory Val. Line" = Rimd,
        tabledata "BET FN Inventory Val. Level" = Rimd,
        tabledata "BET FN Inventory Val. Ind. Lev" = Rimd,
        tabledata "BET FN Stock Depr Age Group" = Rimd,
        tabledata "BET FN Stocktaking Depr" = Rimd,
        tabledata "BET FN Stock Depr Div" = Rimd,
        tabledata "BET FN Stock Depr Div Prd" = Rimd,
        tabledata "BET FN Stock Depr Item Cat" = Rimd,
        tabledata "BET FN Stock Depr Item Cat Prd" = Rimd,
        tabledata "BET FN Stocktaking Depr Invt" = Rimd;
}