/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
query 5232713 "Picking Proposal Order Aggr"
{
    Caption = 'Picking Proposal Order Aggr';

    elements
    {
        dataitem(Picking_Proposal_Presel_Det; "Picking Proposal Presel. Det.")
        {
            filter(Document_No_Filter; "Document No.")
            {
            }
            column(Source_No; "Source No.")
            {
            }
            column(Ship_to_Code; "Ship-to Code")
            {
            }
            column(Sum_Outstanding_Quantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            column(Sum_Outstanding_Amount_LCY; "Outstanding Amount (LCY)")
            {
                Method = Sum;
            }
        }
    }
}

