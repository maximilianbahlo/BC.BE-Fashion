/// <summary>
/// [restacking]
/// </summary>
query 5594111 "BET FN Restacking Calc Loop"
{
    Access = Public;
    Permissions = tabledata "BET FN Restacking Item Colour" = r,
                  tabledata "BET FN Restacking From-Loc." = r;

    elements
    {
        dataitem(BETFNRestackingItemColour; "BET FN Restacking Item Colour")
        {
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            column(Item_No; "Item No.")
            {
            }
            column(Colour; Colour)
            {
            }
            column(Item_Description; "Item Description")
            {
            }
            column(Colour_Description; "Colour Description")
            {
            }
            column(Item_No_2; "Item No. 2")
            {
            }
            column(Vendor_No; "Vendor No.")
            {
            }
            dataitem(BETFNRestackingFromLoc; "BET FN Restacking From-Loc.")
            {
                DataItemLink = "Document No." = BETFNRestackingItemColour."Document No.";
                // DataItemLinkType = InnerJoin;
                column(From_Location_Code; "From-Location Code")
                {
                }
                column(Attached_to_Company; "Attached to Company")
                {
                }
                column(Customer_Price_Group; "Customer Price Group")
                {
                }
            }
        }
    }
}

