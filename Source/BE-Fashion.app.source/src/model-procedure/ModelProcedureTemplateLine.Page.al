/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138684 "Model Procedure Template Line"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    AutoSplitKey = true;
    Caption = 'Model Procedur Template Line';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Model Procedure Template Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Task Code"; "Task Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Code.';
                    StyleExpr = "Task CodeAttention";
                }
                field("Task Description"; "Task Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Description.';
                    StyleExpr = "Task DescriptionAttention";
                }
                field("Task Description 2"; "Task Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Task Description 2.';
                    Visible = false;
                }
                field(Dependency; Dependency)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Dependency.';
                }
                field(Duration; Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
                }
                field(Responsibility; Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field("Kind of Receiver"; "Kind of Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Kind of Receiver.';
                }
                field("Sample Type"; "Sample Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sample Type.';
                }
                field("Table ID"; "Table ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table ID.';
                }
                field("Field ID"; "Field ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field ID.';
                }
                field("Calculation Condition"; "Calculation Condition")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Condition.';
                }
                field("Affects Ending Date"; "Affects Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the affected ending date.';
                }
                field("Table Name"; "Table Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Table Name.';
                }
                field("Field Name"; "Field Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Field Name.';
                }
                field("Linked To var. Order Status"; "Linked To var. Order Status")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Linked To var. Order Status.';
                }
                field("Linked To Order Status Text"; "Linked To Order Status Text")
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
        if SuccessorExists(Rec) then
            "Task CodeAttention" := false
        else
            ;
    end;

    local procedure TaskDescriptionOnFormat()
    begin
        if SuccessorExists(Rec) then
            "Task DescriptionAttention" := false
        else
            ;
    end;
}

