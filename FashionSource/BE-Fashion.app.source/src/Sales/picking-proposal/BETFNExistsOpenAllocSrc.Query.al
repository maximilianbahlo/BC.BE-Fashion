/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
query 5407695 "BET FN Exists Open Alloc Src"
{
    Access = Public;
    Permissions = tabledata "BET FN Pickg Prpsl Presel Dtl" = r,
                      tabledata "BET FN Picking Proposal Header" = r;

    elements
    {
        dataitem(Picking_Proposal_Presel_Det; "BET FN Pickg Prpsl Presel Dtl")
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
            dataitem(Picking_Proposal_Header; "BET FN Picking Proposal Header")
            {
                DataItemLink = "No." = Picking_Proposal_Presel_Det."Document No.";
                DataItemTableFilter = Status = filter(<> Finished);
                column(Status; Status)
                {
                }
            }
        }
    }
}

