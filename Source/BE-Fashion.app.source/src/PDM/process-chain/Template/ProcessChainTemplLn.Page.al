namespace BeTerna.PDM.ProcessChain.Template;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407649 "Process Chain Templ Ln"
{
    ApplicationArea = All;
    Caption = 'Process Chain Template Line';
    PageType = List;
    SourceTable = "Process Chain Templ Ln";
    UsageCategory = Lists;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    DeleteAllowed = false;
    Extensible = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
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
                field(Responsibility; Rec.Responsibility)
                {
                }
                field(Team; Rec.Team)
                {
                }
                field("Update Due Date Direction"; Rec."Update Due Date Direction")
                {
                }
                field("Duration"; Rec."Duration")
                {
                }
                field("Receiver Type"; Rec."Receiver Type")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }
}
