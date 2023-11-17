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

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; Rec."Task Code")
                {
                    ToolTip = 'Specifies the Task Code.';
                    StyleExpr = "Task CodeAttention";
                }
                field("Task Description"; Rec."Task Description")
                {
                    ToolTip = 'Specifies the Task Description.';
                    StyleExpr = "Task DescriptionAttention";
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                    ToolTip = 'Specifies the Task Description 2.';
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ToolTip = 'Specifies the Dependency.';
                }
                field(Duration; Rec.Duration)
                {
                    ToolTip = 'Specifies the Duration.';
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
                field("Kind of Receiver"; Rec."Kind of Receiver")
                {
                    ToolTip = 'Specifies the Kind of Receiver.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ToolTip = 'Specifies the Sample Type.';
                }
                field("Table ID"; Rec."Table ID")
                {
                    ToolTip = 'Specifies the Table ID.';
                }
                field("Field ID"; Rec."Field ID")
                {
                    ToolTip = 'Specifies the Field ID.';
                }
                field("Calculation Condition"; Rec."Calculation Condition")
                {
                    ToolTip = 'Specifies the Calculation Condition.';
                }
                field("Affects Ending Date"; Rec."Affects Ending Date")
                {
                    ToolTip = 'Specifies the affected ending date.';
                }
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Specifies the Table Name.';
                }
                field("Field Name"; Rec."Field Name")
                {
                    ToolTip = 'Specifies the Field Name.';
                }
                field("Linked To var. Order Status"; Rec."Linked To var. Order Status")
                {
                    ToolTip = 'Specifies the Linked To var. Order Status.';
                }
                field("Linked To Order Status Text"; Rec."Linked To Order Status Text")
                {
                    ToolTip = 'Specifies the Linked To Order Status Text.';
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

