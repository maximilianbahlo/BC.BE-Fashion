namespace BeTerna.Fashion.Inventory;

permissionset 5079401 "IVA - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Inventory Valuation, Edit', MaxLength = 30;
    IncludedPermissionSets = "IVA - View";
    Permissions =
        tabledata "BET FN Inventory Val. Header" = RIMD,
        tabledata "BET FN Inventory Val. Line" = RIMD,
        tabledata "BET FN Inventory Val. Level" = RIMD,
        tabledata "BET FN Inventory Val. Ind. Lev" = RIMD,
        tabledata "BET FN Stock Depr Age Group" = RIMD,
        tabledata "BET FN Stocktaking Depr" = RIMD,
        tabledata "BET FN Stock Depr Div" = RIMD,
        tabledata "BET FN Stock Depr Div Prd" = RIMD,
        tabledata "BET FN Stock Depr Item Cat" = RIMD,
        tabledata "BET FN Stock Depr Item Cat Prd" = RIMD,
        tabledata "BET FN Stocktaking Depr Invt" = RIMD;
}