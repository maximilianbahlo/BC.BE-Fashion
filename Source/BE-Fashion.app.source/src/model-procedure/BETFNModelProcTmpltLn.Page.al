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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; Rec."Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                    StyleExpr = "Task CodeAttention";
                }
                field("Task Description"; Rec."Task Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Description.';
                    StyleExpr = "Task DescriptionAttention";
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Description 2.';
                    Visible = false;
                }
                field(Dependency; Rec.Dependency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dependency.';
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field("Kind of Receiver"; Rec."Kind of Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Kind of Receiver.';
                }
                field("Sample Type"; Rec."Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field("Table ID"; Rec."Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                }
                field("Field ID"; Rec."Field ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field ID.';
                }
                field("Calculation Condition"; Rec."Calculation Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Condition.';
                }
                field("Affects Ending Date"; Rec."Affects Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the affected ending date.';
                }
                field("Table Name"; Rec."Table Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table Name.';
                }
                field("Field Name"; Rec."Field Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Name.';
                }
                field("Linked To var. Order Status"; Rec."Linked To var. Order Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Linked To var. Order Status.';
                }
                field("Linked To Order Status Text"; Rec."Linked To Order Status Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Linked To Order Status Text.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
        [InDataSet]
        "Task CodeAttention": Boolean;
        [InDataSet]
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

