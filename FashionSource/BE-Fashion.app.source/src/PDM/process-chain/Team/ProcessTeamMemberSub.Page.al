namespace BeTerna.PDM.ProcessChain.Team;
using Microsoft.CRM.Team;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407747 "Process Team Member Sub"
{
    ApplicationArea = All;
    Caption = 'Process Team Member Sub';
    PageType = ListPart;
    SourceTable = "Team Salesperson";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Salesperson Code"; Rec."Salesperson Code")
                {
                    ToolTip = 'Salesperson Code';
                }
                field("Salesperson Name"; Rec."Salesperson Name")
                {
                    ToolTip = 'Salesperson Name';
                }
            }
        }
    }
}
