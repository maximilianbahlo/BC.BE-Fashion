namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
tableextension 5079217 "Process Chain Salesp/Purchaser" extends "Salesperson/Purchaser"
{
    fields
    {
        field(5079300; "BET FN Process Chain Person"; Boolean)
        {
            Caption = 'Process Chain Person';
            ToolTip = 'Sign a Salesperson/Purchaser additional as a Process Chain Person.';
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
        }
    }
}
