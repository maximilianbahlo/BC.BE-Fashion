page 5138685 "Model Procedure Tasks"
{
    Caption = 'Model Procedur Taks';
    PageType = List;
    SourceTable = "Model Procedure Tasks";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field(Responsibility; Responsibility)
                {
                }
                field(Duration; Duration)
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
                field("Variable Shipping Time"; "Variable Shipping Time")
                {
                }
                field("Inbound Update Only"; "Inbound Update Only")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

