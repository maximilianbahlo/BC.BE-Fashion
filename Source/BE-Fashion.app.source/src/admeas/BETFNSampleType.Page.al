/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138717 "BET FN Sample Type"
{
    ApplicationArea = All;
    Caption = 'Sample Type';
    PageType = List;
    SourceTable = "BET FN Sample Type";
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
                field("Sample Order Type"; Rec."Sample Order Type")
                {
                    ToolTip = 'Specifies the Sample Order Type.';
                }
                field("Order Type Code"; Rec."Order Type Code")
                {
                    ToolTip = 'Specifies the Order Type Code.';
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
