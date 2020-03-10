page 5138684 "Model Procedure Template Line"
{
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
                    StyleExpr = "Task CodeAttention";
                }
                field("Task Description"; "Task Description")
                {
                    StyleExpr = "Task DescriptionAttention";
                }
                field("Task Description 2"; "Task Description 2")
                {
                    Visible = false;
                }
                field(Dependency; Dependency)
                {
                }
                field(Duration; Duration)
                {
                }
                field(Responsibility; Responsibility)
                {
                }
                field("Kind of Receiver"; "Kind of Receiver")
                {
                }
                field("Sample Type"; "Sample Type")
                {
                }
                field("Table ID"; "Table ID")
                {
                }
                field("Field ID"; "Field ID")
                {
                }
                field("Calculation Condition"; "Calculation Condition")
                {
                }
                field("Affects Ending Date"; "Affects Ending Date")
                {
                }
                field("Table Name"; "Table Name")
                {
                }
                field("Field Name"; "Field Name")
                {
                }
                field("Linked To var. Order Status"; "Linked To var. Order Status")
                {
                }
                field("Linked To Order Status Text"; "Linked To Order Status Text")
                {
                }
            }
        }
        area(factboxes)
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

