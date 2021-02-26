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
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Responsibility.';
                }
                field(Duration; Rec.Duration)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duration.';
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
                field("Variable Shipping Time"; Rec."Variable Shipping Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the shipping time is variable.';
                }
                field("Inbound Update Only"; Rec."Inbound Update Only")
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

