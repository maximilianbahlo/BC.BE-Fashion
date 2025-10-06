namespace BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407729 "Process Chain Ln List"
{
    ApplicationArea = All;
    Caption = 'Process Chain Lines';
    PageType = List;
    SourceTable = "Process Chain Ln";
    UsageCategory = None;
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
                field("Source No."; Rec."Source No.")
                {
                }
                field(Description; Rec."Description")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                }
                field("Process Chain Tmpl Code"; Rec."Process Chain Tmpl Code")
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
                field(Team; Rec.Team)
                {
                }
                field("Duration"; Rec."Duration")
                {
                }
                field("Update Due Date Direction"; Rec."Update Due Date Direction")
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
    actions
    {

        area(Navigation)
        {
            action("Process Chain Card")
            {
                ApplicationArea = All;
                Caption = 'Process Chain Document';
                ToolTip = 'Open Process Chain Card';
                Image = Document;
                trigger OnAction()
                var
                    ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
                begin
                    ProcessChainLnMgt.OpenProcessChainCardForProcessChainLn(Rec);
                end;
            }
            separator(Navigation5079000)
            {
            }
            action("Source Document")
            {
                ApplicationArea = All;
                Caption = 'Source Document';
                ToolTip = 'Open Source Document';
                Image = Card;
                trigger OnAction()
                var
                    ProcessChainLnMgt: Codeunit "Process Chain Ln Mgt";
                begin
                    ProcessChainLnMgt.OpenSourceDocumentForProcessChainLn(Rec);
                end;
            }
        }
    }
}

