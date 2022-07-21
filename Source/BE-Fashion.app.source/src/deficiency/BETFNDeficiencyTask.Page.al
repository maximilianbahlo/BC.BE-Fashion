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
        area(content)
        {
            repeater(Control5079208)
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
                }
                field("Base Quantity"; Rec."Base Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Quantity.';
                }
                field("Price (LCY)"; Rec."Price (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price (LCY).';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

