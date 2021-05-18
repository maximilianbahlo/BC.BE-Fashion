/// <summary>
/// [restacking]
/// Modules: 
/// </summary>
query 5581071 "BET FN Item Restg To Loc Count"
{
    Caption = 'Item Restacking To Location Count';

    elements
    {
        dataitem(Restacking_Inbound_Quantity; "BET FN Item Restg Inbound Qty")
        {
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            filter(FromLocation_Filter; "From Location Code")
            {
            }
            column(To_Location_Code; "To Location Code")
            {
            }
            column(Count_ToLocOccurrence)
            {
                Method = Count;
            }
        }
    }
}

