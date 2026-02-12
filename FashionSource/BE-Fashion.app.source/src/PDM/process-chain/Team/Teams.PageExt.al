namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
pageextension 5079280 "Teams" extends Teams
{
    layout
    {
        addafter("Name")
        {
            field("BET FN Process Chain Main Team"; Rec."BET FN Process Chain Team")
            {
                ApplicationArea = All;

            }
        }
    }
}