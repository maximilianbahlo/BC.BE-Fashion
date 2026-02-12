/// <summary>
/// Query BET FN EDS Purch. Cr. Memos (ID 5594137).
/// </summary>
query 5594137 "BET FN EDS Purch. Cr. Memos"
{
    // version FN,EDS
    Access = Public;
    Permissions = tabledata "Purchase Line" = r,
                  tabledata Item = r,
                  tabledata "BET FN Colours Assigned" = r,
                  tabledata Location = r,
                  tabledata "Item Category" = r;

    elements
    {
        dataitem(Purchase_Line; "Purchase Line")
        {
            DataItemTableFilter = "Document Type" = const("Credit Memo");
            filter(DocNo_Filter; "Document No.")
            {
            }
            column(Document_No; "Document No.")
            {
            }
            column(Type; Type)
            {
            }
            column(ItemNo; "No.")
            {
            }
            column(ItemNo_2; "BET FN No 2")
            {
            }
            column(Colour; "BET FN Colour")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(Quantity; Quantity)
            {
            }
            column(Quantity_Base; "Quantity (Base)")
            {
            }
            column(Line_Amount; "Line Amount")
            {
            }
            column(Amount_Including_VAT; "Amount Including VAT")
            {
            }
            column(Return_Shipment_No; "Return Shipment No.")
            {
            }
            column(Due_Date; "BET FN Due Date")
            {
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Purchase_Line."No.";
                column(Item_Description; Description)
                {
                }
                column(Item_Category_Code; "Item Category Code")
                {
                }
                column(Division; "BET FN Division")
                {
                }
                column(Division_Description; "BET FN Division Description")
                {
                }
                column(Main_Waregroup; "BET FN Main Waregroup")
                {
                }
                column(Main_Waregroup_Description; "BET FN Main Waregroup Desc")
                {
                }
                column(Brand; "BET FN Brand")
                {
                }
                dataitem(Colours_Assigned; "BET FN Colours Assigned")
                {
                    DataItemLink = "Item No." = Purchase_Line."No.", "Colour Code" = Purchase_Line."BET FN Colour";
                    column(Colour_Description; "Colour Description")
                    {
                    }
                    dataitem(Location; Location)
                    {
                        DataItemLink = Code = Purchase_Line."Location Code";
                        column(Location_Name; Name)
                        {
                        }
                        column(Global_Dimension_1_Code; "BET FN Global Dim 1 Code")
                        {
                        }
                        column(Global_Dimension_2_Code; "BET FN Global Dim 2 Code")
                        {
                        }
                        column(Location_Price_Group; "BET FN Location Price Group")
                        {
                        }
                        dataitem(Item_Category; "Item Category")
                        {
                            DataItemLink = Code = Item."Item Category Code";
                            column(Description; Description)
                            {
                            }
                        }
                    }
                }
            }
        }
    }
}

