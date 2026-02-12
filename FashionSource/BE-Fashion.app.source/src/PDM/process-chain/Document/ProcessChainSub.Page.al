namespace BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407728 "Process Chain Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Process Chain Ln";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Procedure Template Code"; Rec."Process Chain Tmpl Code")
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
                field(Responsibility; Rec.Responsibility)
                {
                }
                field("Duration"; Rec."Duration")
                {
                }
                field("Update Due Date Direction"; Rec."Update Due Date Direction")
                {
                }
                field("Receiver Type"; Rec."Receiver Type")
                {
                }
                field("Next Task Code"; Rec."Next Task Code")
                {
                }
                field("Previous Task Code"; Rec."Previous Task Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("Due Date"; Rec."Due Date")
                {
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                }
                field("Manual Start Date"; Rec."Manual Start Date")
                {
                }
                field("Manual Due Date"; Rec."Manual Due Date")
                {
                }
            }
        }
    }
}
