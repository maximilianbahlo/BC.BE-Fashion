/// <summary>
/// [currency-planning]
/// Modules: 
/// </summary>
query 5079206 "BET FN CurrPlanGetOutstPrchAmt"
{
    Access = Public;
    Permissions = tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    elements
    {
        dataitem(Purchase_Header; "Purchase Header")
        {
            filter(Buy_from_Vendor_No_Filter; "Buy-from Vendor No.")
            {
            }
            filter(Document_Typ_Filter; "Document Type")
            {
            }
            filter(Due_Date_Filter; "Due Date")
            {
            }
            filter(Currency_Code_Filter; "Currency Code")
            {
            }
            filter(Status_Filter; Status)
            {
            }
            column(Document_Type; "Document Type")
            {
            }
            column(Buy_from_Vendor_No; "Buy-from Vendor No.")
            {
            }
            dataitem(Purchase_Line; "Purchase Line")
            {
                DataItemLink = "Document Type" = Purchase_Header."Document Type", "Document No." = Purchase_Header."No.";
                filter(Type_Filter; Type)
                {
                }
                filter(Source_No_Filter; "Document No.")
                {
                }
                column(Sum_Amount_Including_VAT; "Amount Including VAT")
                {
                    Method = Sum;
                }
                column(Sum_Quantity; Quantity)
                {
                    Method = Sum;
                }
            }
        }
    }
}

