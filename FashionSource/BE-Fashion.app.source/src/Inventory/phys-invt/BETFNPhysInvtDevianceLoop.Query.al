/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
query 5407543 "BET FN Phys Invt Deviance Loop"
{
    Access = Public;
    OrderBy = ascending(ItemCategoryCode), ascending(ItemNo), ascending(Colour);
    Permissions = tabledata "Phys. Invt. Order Line" = r,
                      tabledata Location = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "Item Category" = r,
                      tabledata "BET FN Colours Assigned" = r;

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
            filter(ItemNo2_Filter; "BET FN No 2")
            {
            }
            column(DocumentNo; "Document No.")
            {
            }
            column(ItemCategoryCode; "Item Category Code")
            {
            }
            column(No2; "BET FN No 2")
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
            column(DivisionCode; "BET FN Division")
            {
            }
            column(MainWaregroupCode; "BET FN Main Waregroup")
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
                dataitem(Division; "BET FN Division")
                {
                    DataItemLink = Code = Phys_Invt_Order_Line."BET FN Division";
                    column(DivisionDescription; Description)
                    {
                    }
                    dataitem(Main_Waregroup; "BET FN Main Waregroup")
                    {
                        DataItemLink = Code = Phys_Invt_Order_Line."BET FN Main Waregroup";
                        column(MainWGDescription; Description)
                        {
                        }
                        dataitem(Item_Category; "Item Category")
                        {
                            DataItemLink = Code = Phys_Invt_Order_Line."Item Category Code";
                            column(ItemCatDescription; Description)
                            {
                            }
                            dataitem(Colours_Assigned; "BET FN Colours Assigned")
                            {
                                DataItemLink = "Item No." = Phys_Invt_Order_Line."Item No.", "Colour Code" = Phys_Invt_Order_Line."BET FN Colour";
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

