/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
query 5407692 "BET FN Sales Per Brand"
{

    Caption = 'Sales Per Brand';
    Access = Public;
    Permissions = tabledata "Value Entry" = r,
                      tabledata Item = r;

    elements
    {
        dataitem(Value_Entry; "Value Entry")
        {
            DataItemTableFilter = "Item Ledger Entry Type" = const(Sale);
            filter(Posting_Date_QF; "Posting Date")
            {
            }
            column(Sum_Sales_Amount_Actual; "Sales Amount (Actual)")
            {
                Method = Sum;
            }
            dataitem(Item; Item)
            {
                DataItemLink = "No." = Value_Entry."Item No.";
                filter(Brand_QF; "BET FN Brand")
                {
                }
                column(Brand; "BET FN Brand")
                {
                }
            }
        }
    }
}

