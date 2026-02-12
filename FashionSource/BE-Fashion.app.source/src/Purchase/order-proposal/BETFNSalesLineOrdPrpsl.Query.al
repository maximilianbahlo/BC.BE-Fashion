/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
query 5232710 "BET FN Sales Line Ord Prpsl"
{
    Access = Public;
    Permissions = tabledata "Sales Line" = r,
                      tabledata Item = r,
                      tabledata "Item Variant" = r,
                      tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata Vendor = r;

    elements
    {
        dataitem(Sales_Line; "Sales Line")
        {
            DataItemTableFilter = "Document Type" = const(Order), Type = const(Item), "Variant Code" = filter(<> ''), "No." = filter(<> '');
            filter(NoFilter; "No.")
            {
            }
            filter(No2Filter; "BET FN No 2")
            {
            }
            filter(ShipmenDateFilter; "Shipment Date")
            {
            }
            filter(LocationFilter; "Location Code")
            {
            }
            filter(OrderSaesonFilter; "BET FN Order Season")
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
                filter(CollectionFilter; "BET FN Collection")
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
                    column(Size_Run; "BET FN Size Run")
                    {
                    }
                    column(Size; "BET FN Size")
                    {
                    }
                    column(Colour; "BET FN Colour")
                    {
                    }
                    dataitem(Colours_Assigned; "BET FN Colours Assigned")
                    {
                        DataItemLink = "Item No." = Item_Variant."Item No.", "Colour Code" = Item_Variant."BET FN Colour";
                        column(Colour_Description; "Colour Description")
                        {
                        }
                        dataitem(Sizes_Assigned; "BET FN Sizes Assigned")
                        {
                            DataItemLink = "Size Run" = Item_Variant."BET FN Size Run", Size = Item_Variant."BET FN Size";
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

