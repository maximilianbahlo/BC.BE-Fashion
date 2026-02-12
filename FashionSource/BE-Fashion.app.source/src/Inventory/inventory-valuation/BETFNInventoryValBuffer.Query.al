/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
query 5594081 "BET FN Inventory Val. Buffer"
{
    // version FN,LB
    Access = Public;
    Permissions = tabledata "BET FN Inventory Val. Line" = r;

    elements
    {
        dataitem(BETFNInventoryValLine; "BET FN Inventory Val. Line")
        {
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Item_No_2; "Item No. 2")
            {
            }
            column(Description; Description)
            {
            }
            column(Colour; Colour)
            {
            }
            column(Colour_Description; "Colour Description")
            {
            }
            column(Location; Location)
            {
            }
            column(Inventory; Inventory)
            {
            }
            column(First_Receipt_Date; "First Receipt Date")
            {
            }
            column(Last_Receipt_Date; "Last Receipt Date")
            {
            }
            column(Source_Season; "Source Season")
            {
            }
            column(Item_Category_Code; "Item Category Code")
            {
            }
            column(Category_Description; "Category Description")
            {
            }
            column(Main_Waregroup; "Main Waregroup")
            {
            }
            column(Main_Waregroup_Description; "Main Waregroup Description")
            {
            }
            column(Division; Division)
            {
            }
            column(Division_Description; "Division Description")
            {
            }
            column(Brand; Brand)
            {
            }
            column(Inventory_Posting_Group; "Inventory Posting Group")
            {
            }
            column(Inventory_Posting_Gr_Descr; "Inventory Posting Gr. Descr.")
            {
            }
            column(Cost_Amount_Tot_Act; "Cost Amount Tot. (Act)")
            {
            }
            column(Cost_Amount_Tot_Exp; "Cost Amount Tot. (Exp)")
            {
            }
            column(Depreciation_Amount; "Depreciation Amount")
            {
            }
            column(Revaluation_Amount; "Revaluation Amount")
            {
            }
        }
    }
}

