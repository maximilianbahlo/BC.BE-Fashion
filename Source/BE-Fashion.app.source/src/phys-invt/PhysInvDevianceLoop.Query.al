/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
query 5407543 "Phys.Inv. Deviance Loop"
{
    // beterna CLI 24.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    OrderBy = Ascending (ItemCategoryCode), Ascending (ItemNo), Ascending (Colour);

    elements
    {
        dataitem(Phys_Invt_Order_Line; "Phys. Invt. Order Line")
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
            filter(ItemNo2_Filter; "No. 2")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(ItemCategoryCode; "Item Category Code")
            {
            }
            column(No2; "No. 2")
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
            column(PosQtyBase_Sum; "Pos. Qty. (Base)")
            {
                Method = Sum;
            }
            column(NegQtyBase_Sum; "Neg. Qty. (Base)")
            {
                Method = Sum;
            }
            column(QtyExpectedBase_Sum; "Qty. Expected (Base)")
            {
                Method = Sum;
            }
            column(QtyRecordedBase_Sum; "Qty. Recorded (Base)")
            {
                Method = Sum;
            }
            dataitem(Location; Location)
            {
                DataItemLink = Code = Phys_Invt_Order_Line."Location Code";
                column(LocationName; Name)
                {
                }
                dataitem(Division; Division)
                {
                    DataItemLink = Code = Phys_Invt_Order_Line.Division;
                    column(DivisionDescription; Description)
                    {
                    }
                    dataitem(Main_Waregroup; "Main Waregroup")
                    {
                        DataItemLink = Code = Phys_Invt_Order_Line."Main Waregroup";
                        column(MainWGDescription; Description)
                        {
                        }
                        dataitem(Item_Category; "Item Category")
                        {
                            DataItemLink = Code = Phys_Invt_Order_Line."Item Category Code";
                            column(ItemCatDescription; Description)
                            {
                            }
                            dataitem(Colours_Assigned; "Colours Assigned")
                            {
                                DataItemLink = "Item No." = Phys_Invt_Order_Line."Item No.", "Colour Code" = Phys_Invt_Order_Line.Colour;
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

