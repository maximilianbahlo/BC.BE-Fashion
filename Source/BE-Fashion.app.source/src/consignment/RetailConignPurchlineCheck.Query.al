/// <summary>
/// [consignment]
/// Modules: 
/// </summary>
query 5407703 "Retail Conign. Purchline Check"
{

    elements
    {
        dataitem(Purchase_Line; "Purchase Line")
        {
            DataItemTableFilter = Type = CONST(Item), "No." = FILTER(<> '');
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
                filter(Retail_Consigment_Type_Filter; "Retail Consigment Type")
                {
                }
                column(Vendor_Item_No; "Vendor Item No.")
                {
                }
                column(Retail_Consigment_Type; "Retail Consigment Type")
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
                    column(Retail_Con_Def_Gen_P_P_G; "Retail Con. Def. Gen. P. P. G")
                    {
                    }
                    column(Retail_Con_Def_Inv_Post_G; "Retail Con. Def. Inv. Post. G.")
                    {
                    }
                }
            }
        }
    }
}

