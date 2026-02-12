query 5079205 "BET FN Purch Comp Ord Prps"
{
    QueryType = Normal;
    Access = Public;
    Permissions = tabledata "BET FN Purchase Component Line" = r,
                      tabledata Item = r;

    elements
    {
        dataitem(BETFNPurchaseComponentLine; "BET FN Purchase Component Line")
        {
            column(ItemNo; "Item No.")
            {
            }
            column(ItemNo2; "Item No. 2")
            {
            }
            column(Size; Size)
            {
            }
            column(SizeRun; "Size Run")
            {
            }
            column(ColourCode; "Colour Code")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(Quantity__Base_; "Quantity (Base)")
            {
                Method = Sum;
            }
            column(Quantity_Provided__Base_; "Quantity Provided (Base)")
            {
                Method = Sum;
            }
            column(Outstanding_Quantity__Base_; "Outstanding Quantity (Base)")
            {
                Method = Sum;
            }
            filter(Component_Buy_from_Vendor_No_; "Component Buy-from Vendor No.")
            {

            }
            filter(Component_Location_Code; "Component Location Code")
            {

            }
            filter(VendorComponentLocationCode; "Vendor Component Location Code")
            {
            }
            filter(Providing_Date; "Providing Date")
            {

            }
            filter(ModelNo; "Model No.")
            {
            }
            filter(ModelVariantCode; "Model Variant Code")
            {
            }
            filter(Document_Type; "Document Type")
            {

            }
            filter(In_Providing_Document; "In Providing Document")
            {

            }

            dataitem(Item; Item)
            {
                DataItemLink = "No." = BETFNPurchaseComponentLine."Item No.";
                filter(ItemCategoryFilter; "Item Category Code")
                {
                }
            }

        }
    }

}
