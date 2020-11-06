/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
query 5232710 "Sales Line OrdProp"
{
    // beterna MTH 10.09.18 Umstellung auf Basismengen


    elements
    {
        dataitem(Sales_Line; "Sales Line")
        {
            DataItemTableFilter = "Document Type" = CONST(Order), Type = CONST(Item), "Variant Code" = FILTER(<> ''), "No." = FILTER(<> '');
            filter(NoFilter; "No.")
            {
            }
            filter(No2Filter; "No. 2")
            {
            }
            filter(ShipmenDateFilter; "Shipment Date")
            {
            }
            filter(LocationFilter; "Location Code")
            {
            }
            filter(OrderSaesonFilter; "Order Season")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(No; "No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(SumQuantitySales; "Quantity (Base)")
            {
                Method = Sum;
            }
            column(SumOutstandingQuantitySales; "Outstanding Qty. (Base)")
            {
                Method = Sum;
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Sales_Line."No.";
                filter(VendorNoFilter; "Vendor No.")
                {
                }
                filter(ItemCategoryFilter; "Item Category Code")
                {
                }
                column(No_2; "No. 2")
                {
                }
                column(Description; Description)
                {
                }
                column(Description_2; "Description 2")
                {
                }
                column(Vendor_No; "Vendor No.")
                {
                }
                column(Item_Category_Code; "Item Category Code")
                {
                }
                dataitem(Item_Variant; "Item Variant")
                {
                    DataItemLink = "Item No." = Sales_Line."No.", Code = Sales_Line."Variant Code";
                    column(Size_Run; "Size Run")
                    {
                    }
                    column(Size; Size)
                    {
                    }
                    column(Colour; Colour)
                    {
                    }
                    dataitem(Colours_Assigned; "Colours Assigned")
                    {
                        DataItemLink = "Item No." = Item_Variant."Item No.", "Colour Code" = Item_Variant.Colour;
                        column(Colour_Description; "Colour Description")
                        {
                        }
                        dataitem(Sizes_Assigned; "Sizes Assigned")
                        {
                            DataItemLink = "Size Run" = Item_Variant."Size Run", Size = Item_Variant.Size;
                            column(Size_Sequence; Sequence)
                            {
                            }
                            dataitem(Vendor; Vendor)
                            {
                                DataItemLink = "No." = Item."Vendor No.";
                                column(VendorName; Name)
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

