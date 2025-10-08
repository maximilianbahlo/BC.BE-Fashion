namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
tableextension 5079216 "Team Salesperson" extends "Team Salesperson"
{
    fields
    {
        field(5079200; "BET FN Process Chain Team"; Boolean)
        {
            Caption = 'Process Chain Team';
            ToolTip = 'Sign a Team as a Process Chain Team.';
            Editable = false;
            DataClassification = CustomerContent;
            AllowInCustomizations = AsReadOnly;
        }
    }
}
