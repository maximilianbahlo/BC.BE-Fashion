namespace BeTerna.PDM.ProcessChain.Template;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407650 "Process Chain Templ Ln Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Process Chain Templ Ln";
    PopulateAllFields = true;
    AutoSplitKey = true;
    Extensible = true;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Task Code"; Rec."Task Code")
                {
                }
                field("Task Description"; Rec."Task Description")
                {
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                }
                field("Next Task Code"; Rec."Next Task Code")
                {
                }
                field("Duration"; Rec."Duration")
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field(Team; Rec.Team)
                {
                }

                field("Update Due Date Direction"; Rec."Update Due Date Direction")
                {
                }
                field("Receiver Type"; Rec."Receiver Type")
                {
                }
            }
        }
    }
}
