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
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#37157 Removed to Page Process Chain Task';
    ObsoleteTag = '26.0';


    layout
    {
        area(Content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field("Duration"; Rec.Duration)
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
                field("Variable Shipping Time"; Rec."Variable Shipping Time")
                {
                }
                field("Inbound Update Only"; Rec."Inbound Update Only")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

