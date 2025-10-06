/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138684 "BET FN Model Proc Tmplt Ln"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Model Procedur Template Line';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Model Proc Tmplt Ln";
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed due to Process Chain Otimization';
    ObsoleteTag = '26.0';
    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; Rec."Task Code")
                {
                    StyleExpr = "Task CodeAttention";
                }
                field("Task Description"; Rec."Task Description")
                {
                    StyleExpr = "Task DescriptionAttention";
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                }
                field("Duration"; Rec.Duration)
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field("Kind of Receiver"; Rec."Kind of Receiver")
                {
                }
                field("Sample Type"; Rec."Sample Type")
                {
                }
                field("Table ID"; Rec."Table ID")
                {
                }
                field("Field ID"; Rec."Field ID")
                {
                }
                field("Calculation Condition"; Rec."Calculation Condition")
                {
                }
                field("Affects Ending Date"; Rec."Affects Ending Date")
                {
                }
                field("Table Name"; Rec."Table Name")
                {
                }
                field("Field Name"; Rec."Field Name")
                {
                }
                field("Linked To var. Order Status"; Rec."Linked To var. Order Status")
                {
                }
                field("Linked To Order Status Text"; Rec."Linked To Order Status Text")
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
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        TaskCodeOnFormat();
        TaskDescriptionOnFormat();
    end;

    var
        "Task CodeAttention": Boolean;
        "Task DescriptionAttention": Boolean;

    local procedure TaskCodeOnFormat()
    begin
        if Rec.SuccessorExists(Rec) then
            "Task CodeAttention" := false
        else
            ;
    end;

    local procedure TaskDescriptionOnFormat()
    begin
        if Rec.SuccessorExists(Rec) then
            "Task DescriptionAttention" := false
        else
            ;
    end;
}

