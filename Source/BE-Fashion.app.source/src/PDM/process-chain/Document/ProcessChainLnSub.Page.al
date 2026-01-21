namespace BeTerna.PDM.ProcessChain.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407733 "Process Chain Ln Sub"
{
    ApplicationArea = All;
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "Process Chain Ln";
    Extensible = true;
    InsertAllowed = false;
    DeleteAllowed = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Process Chain Tmpl Code"; Rec."Process Chain Tmpl Code")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Task Code"; Rec."Task Code")
                {
                    Style = Strong;
                    StyleExpr = TaskCodeEmphasize;
                }
                field("Task Description"; Rec."Task Description")
                {
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                    Visible = false;
                    Style = Strong;
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field(Team; Rec.Team)
                {
                }
                field("Next Task Code"; Rec."Next Task Code")
                {
                }
                field("Previous Task Code"; Rec."Previous Task Code")
                {
                    Visible = false;
                }
                field("Sequence No. (Forward)"; Rec."Sequence No. (Forward)")
                {
                    Visible = false;
                }
                field("Sequence No. (Backward)"; Rec."Sequence No. (Backward)")
                {
                    Visible = false;
                }
                field("Sequence No. (Actual)"; Rec."Sequence No. (Actual)")
                {
                    Visible = false;
                }
                field("Duration"; Rec."Duration")
                {
                }
                field("Update Due Date Direction"; Rec."Update Due Date Direction")
                {
                }

                field("Start Date"; Rec."Start Date")
                {
                    Style = Strong;
                    StyleExpr = StartDateEmphasize;

                }
                field("Due Date"; Rec."Due Date")
                {
                    Style = Strong;
                    StyleExpr = DueDateEmphasize;
                }
                field("Confirmed Date"; Rec."Confirmed Date")
                {
                }
                field("Manual Start Date"; Rec."Manual Start Date")
                {
                    Visible = false;
                }
                field("Manual Due Date"; Rec."Manual Due Date")
                {
                    Visible = false;
                }
                field(Status; Rec.Status)
                {
                }

            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Line)
            {
                Caption = 'Line';
                action("Create Order")
                {
                    Caption = 'Create Purchase / Sales Order';
                    ToolTip = 'Create Purchase / Sales Order';
                    Image = MakeOrder;
                    Enabled = Rec."Receiver Type" <> Rec."Receiver Type"::" ";
                    RunObject = page "Process Chain Creat Doc";
                    RunPageLink = "Document No." = field("Document No."), "Line No." = field("Line No.");
                }
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        ProcessChainLayoutMg: Codeunit "Process Chain Layout Mg";
    begin
        ProcessChainLayoutMg.ProcessChainTaskCodeOnFormat(Rec, TaskCodeEmphasize);
        ProcessChainLayoutMg.ProcessChainDescriptionOnFormat(Rec, DescriptionEmphasize);
        ProcessChainLayoutMg.ProcessChainStartDateOnFormat(Rec, StartDateEmphasize);
        ProcessChainLayoutMg.ProcessChainDueDateOnFormat(Rec, DueDateEmphasize);
    end;

    var
        DescriptionEmphasize: Boolean;
        DueDateEmphasize: Boolean;
        StartDateEmphasize: Boolean;
        TaskCodeEmphasize: Boolean;
}
