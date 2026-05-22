namespace BeTerna.Fashion.Inventory;

permissionset 5079400 "IVA - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Valuation, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Inventory Val. Header" = R,
        tabledata "BET FN Inventory Val. Ind. Lev" = R,
        tabledata "BET FN Inventory Val. Level" = R,
        tabledata "BET FN Inventory Val. Line" = R,
        tabledata "BET FN Stock Depr Age Group" = R,
        tabledata "BET FN Stock Depr Div" = R,
        tabledata "BET FN Stock Depr Div Prd" = R,
        tabledata "BET FN Stock Depr Item Cat" = R,
        tabledata "BET FN Stock Depr Item Cat Prd" = R,
        tabledata "BET FN Stocktaking Depr" = R,
        tabledata "BET FN Stocktaking Depr Invt" = R;
}