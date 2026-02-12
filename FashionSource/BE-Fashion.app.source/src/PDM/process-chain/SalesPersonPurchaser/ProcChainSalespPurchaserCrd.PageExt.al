namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.crm.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
pageextension 5079283 "Proc Chain SalespPurchaser Crd" extends "Salesperson/Purchaser Card"
{
    layout
    {
        addafter(Blocked)
        {
            field("BET FN Process Chain Person"; Rec."BET FN Process Chain Person")
            {
                ApplicationArea = All;
            }
        }
    }
}
