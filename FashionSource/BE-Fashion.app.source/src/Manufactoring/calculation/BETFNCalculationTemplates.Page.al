/// <summary>
/// [calculation]
/// Modules: 
/// </summary>
page 5138676 "BET FN Calculation Templates"
{
    AccessByPermission = tabledata "BET FN Calculation Header" = R;
    ApplicationArea = All;
    Caption = 'Calculation Templates';
    CardPageId = "BET FN Calculation Template";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Calculation Tmplt Hdr";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Compare Type"; Rec."Compare Type")
                {
                }
                field("Description Calculation 1"; Rec."Description Calculation 1")
                {
                }
                field("Description Calculation 2"; Rec."Description Calculation 2")
                {
                }
                field("Description Calculation 3"; Rec."Description Calculation 3")
                {
                }
                field("Description Calculation 4"; Rec."Description Calculation 4")
                {
                }
                field("Description Calculation 5"; Rec."Description Calculation 5")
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
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

