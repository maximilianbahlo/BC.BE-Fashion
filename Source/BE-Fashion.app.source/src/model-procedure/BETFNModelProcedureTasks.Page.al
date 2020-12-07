/// <summary>
/// [model-procedure]
/// Modules: 
/// </summary>
page 5138685 "BET FN Model Procedure Tasks"
{
    ApplicationArea = All;
    Caption = 'Model Procedur Taks';
    PageType = List;
    SourceTable = "BET FN Model Procedure Tasks";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Responsibility; Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field(Duration; Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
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
                field("Variable Shipping Time"; "Variable Shipping Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the shipping time is variable.';
                }
                field("Inbound Update Only"; "Inbound Update Only")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Inbound Update Only.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

