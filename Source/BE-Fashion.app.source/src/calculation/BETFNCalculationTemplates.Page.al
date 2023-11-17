/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138676 "BET FN Calculation Templates"
{
    ApplicationArea = All;
    Caption = 'Calculation Templates';
    CardPageId = "BET FN Calculation Template";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Tmplt Hdr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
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
                field("Compare Type"; Rec."Compare Type")
                {
                    ToolTip = 'Specifies the Compare Type.';
                }
                field("Description Calculation 1"; Rec."Description Calculation 1")
                {
                    ToolTip = 'Specifies the Description Calculation 1.';
                }
                field("Description Calculation 2"; Rec."Description Calculation 2")
                {
                    ToolTip = 'Specifies the Description Calculation 2.';
                }
                field("Description Calculation 3"; Rec."Description Calculation 3")
                {
                    ToolTip = 'Specifies the Description Calculation 3.';
                }
                field("Description Calculation 4"; Rec."Description Calculation 4")
                {
                    ToolTip = 'Specifies the Description Calculation 4.';
                }
                field("Description Calculation 5"; Rec."Description Calculation 5")
                {
                    ToolTip = 'Specifies the Description Calculation 5.';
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
}

