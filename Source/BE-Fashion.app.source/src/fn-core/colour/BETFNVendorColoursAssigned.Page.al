/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407656 "BET FN Vendor Colours Assigned"
{
    // BEDAV USC 14.10.15

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Assigned Vendor Colours';
    PageType = List;
    SourceTable = "BET FN Vendor Colours Assigned";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Colour Code"; Rec."Vendor Colour Code")
                {
                    ToolTip = 'Specifies the Vendor Colour Code.';
                }
                field("Vendor Colour Description"; Rec."Vendor Colour Description")
                {
                    ToolTip = 'Specifies the Vendor Colour Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079209; Links)
            {
                Visible = false;
            }
            systempart(Control5079208; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

