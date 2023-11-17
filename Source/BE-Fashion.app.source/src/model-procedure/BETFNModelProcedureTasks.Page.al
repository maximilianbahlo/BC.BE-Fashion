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
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                    ToolTip = 'Specifies the Responsibility.';
                }
                field(Duration; Rec.Duration)
                {
                    ToolTip = 'Specifies the Duration.';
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
                field("Variable Shipping Time"; Rec."Variable Shipping Time")
                {
                    ToolTip = 'Specifies if the shipping time is variable.';
                }
                field("Inbound Update Only"; Rec."Inbound Update Only")
                {
                    ToolTip = 'Specifies if Inbound Update Only.';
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
    }
}

