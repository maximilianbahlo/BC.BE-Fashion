/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
query 5407695 "Exists Open Alloc.Per Source"
{

    elements
    {
        dataitem(Picking_Proposal_Presel_Det; "Picking Proposal Presel. Det.")
        {
            filter(Filter_Source_No; "Source No.")
            {
            }
            filter(Filter_Source_Line_No; "Source Line No.")
            {
            }
            column(Source_No; "Source No.")
            {
            }
            column(Source_Line_No; "Source Line No.")
            {
            }
            column(Sum_Outstanding_Quantity; "Outstanding Quantity")
            {
                Method = Sum;
            }
            dataitem(Picking_Proposal_Header; "Picking Proposal Header")
            {
                DataItemLink = "No." = Picking_Proposal_Presel_Det."Document No.";
                DataItemTableFilter = Status = FILTER(<> Finished);
                column(Status; Status)
                {
                }
            }
        }
    }
}

