/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138676 "BET FN Calculation Templates"
{
    ApplicationArea = All;
    Caption = 'Calculation Templates';
    CardPageID = "BET FN Calculation Template";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Tmplt Hdr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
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
                field("Compare Type"; Rec."Compare Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Compare Type.';
                }
                field("Description Calculation 1"; Rec."Description Calculation 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 1.';
                }
                field("Description Calculation 2"; Rec."Description Calculation 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 2.';
                }
                field("Description Calculation 3"; Rec."Description Calculation 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 3.';
                }
                field("Description Calculation 4"; Rec."Description Calculation 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 4.';
                }
                field("Description Calculation 5"; Rec."Description Calculation 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description Calculation 5.';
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
}

