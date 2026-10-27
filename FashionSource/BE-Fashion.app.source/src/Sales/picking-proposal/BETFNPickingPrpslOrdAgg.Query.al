/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
query 5232713 "BET FN Picking Prpsl Ord Agg"
{
    Caption = 'Picking Proposal Order Aggr';
    Access = Public;
    Permissions = tabledata "BET FN Pickg Prpsl Presel Dtl" = r;

    elements
    {
        dataitem(Picking_Proposal_Presel_Det; "BET FN Pickg Prpsl Presel Dtl")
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
            column(Shipment_Date; "Shipment Date")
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

