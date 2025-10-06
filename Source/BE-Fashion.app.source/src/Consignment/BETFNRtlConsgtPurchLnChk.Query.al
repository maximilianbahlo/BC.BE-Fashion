/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
query 5407703 "BET FN Rtl Consgt Purch Ln Chk"
{
    Access = Public;
    Permissions = tabledata "Purchase Line" = r,
                      tabledata Item = r,
                      tabledata "Item Category" = r;

    elements
    {
        dataitem(Purchase_Line; "Purchase Line")
        {
            DataItemTableFilter = Type = const(Item), "No." = filter(<> '');
            filter(Document_Type_Filter; "Document Type")
            {
            }
            filter(Document_No_Filter; "Document No.")
            {
            }
            column(No; "No.")
            {
            }
            column(Description; Description)
            {
            }
            column(T39_Gen_Prod_Posting_Group; "Gen. Prod. Posting Group")
            {
            }
            column(T39_Inventory_Posting_Group; "Posting Group")
            {
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Purchase_Line."No.";
                filter(Retail_Consigment_Type_Filter; "BET FN Retail Consignment Type")
                {
                }
                column(Vendor_Item_No; "Vendor Item No.")
                {
                }
                column(Retail_Consigment_Type; "BET FN Retail Consignment Type")
                {
                }
                column(Item_Category_Code; "Item Category Code")
                {
                }
                column(T27_Gen_Prod_Posting_Group; "Gen. Prod. Posting Group")
                {
                }
                column(T27_Inventory_Posting_Group; "Inventory Posting Group")
                {
                }
                dataitem(Item_Category; "Item Category")
                {
                    DataItemLink = Code = Item."Item Category Code";
                    column(Retail_Con_Def_Gen_P_P_G; "BET FN Rtl Con Def Gen Prod PG")
                    {
                    }
                    column(Retail_Con_Def_Inv_Post_G; "BET FN Rtl Con Def Inv Prod PG")
                    {
                    }
                }
            }
        }
    }
}

