namespace BeTerna.PDM.ProcessChain.Team;
using System.Security.User;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
pageextension 5079282 "Process Chain Us. Setup" extends "User Setup"
{

    layout
    {
        addafter("Salespers./Purch. Code")
        {
            field("BET FN Pr. Ch. Respons. Person"; Rec."BET FN Proc Chain Resp Person")
            {
                ApplicationArea = All;
            }
        }
    }
}
