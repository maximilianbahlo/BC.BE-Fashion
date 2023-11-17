/// <summary>
/// [deficiency]
/// Modules: 
/// </summary>
page 5594095 "BET FN Deficiency Task"
{
    ApplicationArea = All;
    Caption = 'Deficiency Task';
    PageType = List;
    SourceTable = "BET FN Deficiency Task";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control5079208)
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
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ToolTip = 'Specifies the Base Quantity.';
                }
                field("Price (LCY)"; Rec."Price (LCY)")
                {
                    ToolTip = 'Specifies the Price (LCY).';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

