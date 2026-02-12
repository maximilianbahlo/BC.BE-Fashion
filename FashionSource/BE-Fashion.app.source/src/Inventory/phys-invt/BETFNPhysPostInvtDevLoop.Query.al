/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
query 5407544 "BET FN Phys Post Invt Dev Loop"
{
    Access = Public;
    OrderBy = ascending(ItemCategoryCode), ascending(ItemNo), ascending(Colour);
    Permissions = tabledata "Phys. Inventory Ledger Entry" = r,
                      tabledata Location = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "Item Category" = r,
                      tabledata "BET FN Colours Assigned" = r;

    elements
    {
        dataitem(Phys_Inventory_Order_Line; "Phys. Inventory Ledger Entry")
        {
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            filter(ItemCategoryCode_Filter; "BET FN Item Category Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(ItemCategoryCode; "BET FN Item Category Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(SizeRun; "BET FN Size Run")
            {
            }
            column(Size; "BET FN Size")
            {
            }
            column(Description; Description)
            {
            }
            column(UnitCost; "Unit Cost")
            {
            }
            column(GrossSalesPriceLCY; "BET FN Gross Sales Price LCY")
            {
            }
            column(QtyExpectedBase_Sum; "Qty. (Calculated)")
            {
                Method = Sum;
            }
            column(QtyRecordedBase_Sum; "Qty. (Phys. Inventory)")
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = Phys_Inventory_Order_Line."Location Code";
                column(LocationName; Name)
                {
                }
                dataitem(Item_Category; "Item Category")
                {
                    DataItemLink = Code = Phys_Inventory_Order_Line."BET FN Item Category Code";
                    column(ItemCatDescription; Description)
                    {
                    }
                    column(DivisionCode; "BET FN Division")
                    {
                    }
                    column(MainWaregroupCode; "BET FN Main Waregroup")
                    {
                    }
                    dataitem(Colours_Assigned; "BET FN Colours Assigned")
                    {
                        DataItemLink = "Item No." = Phys_Inventory_Order_Line."Item No.", "Colour Code" = Phys_Inventory_Order_Line."BET FN Colour";
                        column(ColourDescription; "Colour Description")
                        {
                        }
                        dataitem(Division; "BET FN Division")
                        {
                            DataItemLink = Code = Item_Category."BET FN Division";
                            column(DivisionDescription; Description)
                            {
                            }
                            dataitem(Main_Waregroup; "BET FN Main Waregroup")
                            {
                                DataItemLink = Code = Item_Category."BET FN Main Waregroup";
                                column(MainWGDescription; Description)
                                {
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
