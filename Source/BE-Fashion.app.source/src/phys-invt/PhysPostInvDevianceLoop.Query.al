/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
query 5407544 "Phys.Post.Inv. Deviance Loop"
{
    OrderBy = Ascending (ItemCategoryCode), Ascending (ItemNo), Ascending (Colour);

    elements
    {
        dataitem(Phys_Inventory_Order_Line; "Phys. Inventory Ledger Entry")
        {
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            filter(ItemCategoryCode_Filter; "Item Category Code")
            {
            }
            filter(ItemNo_Filter; "Item No.")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(ItemCategoryCode; "Item Category Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Colour; Colour)
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(SizeRun; "Size Run")
            {
            }
            column(Size; Size)
            {
            }
            column(DivisionCode; Division)
            {
            }
            column(MainWaregroupCode; "Main Waregroup")
            {
            }
            column(Description; Description)
            {
            }
            column(UnitCost; "Unit Cost")
            {
            }
            column(GrossSalesPriceLCY; "Gross Sales Price (LCY)")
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
                dataitem(Division; Division)
                {
                    DataItemLink = Code = Phys_Inventory_Order_Line.Division;
                    column(DivisionDescription; Description)
                    {
                    }
                    dataitem(Main_Waregroup; "Main Waregroup")
                    {
                        DataItemLink = Code = Phys_Inventory_Order_Line."Main Waregroup";
                        column(MainWGDescription; Description)
                        {
                        }
                        dataitem(Item_Category; "Item Category")
                        {
                            DataItemLink = Code = Phys_Inventory_Order_Line."Item Category Code";
                            column(ItemCatDescription; Description)
                            {
                            }
                            dataitem(Colours_Assigned; "Colours Assigned")
                            {
                                DataItemLink = "Item No." = Phys_Inventory_Order_Line."Item No.", "Colour Code" = Phys_Inventory_Order_Line.Colour;
                                column(ColourDescription; "Colour Description")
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

