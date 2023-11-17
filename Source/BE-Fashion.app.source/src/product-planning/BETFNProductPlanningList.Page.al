/// <summary>
/// [product-planning]
/// Modules: 
/// </summary>
page 5079306 "BET FN Product Planning List"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 auskommentiert

    ApplicationArea = All;
    Caption = 'Product Plannings';
    CardPageId = "BET FN Product Planning";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Product Planning";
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
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Plan Type"; Rec."Plan Type")
                {
                    ToolTip = 'Specifies the Plan Type.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field(Division; Rec.Division)
                {
                    ToolTip = 'Specifies the Division.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Delivery Type"; Rec."Delivery Type")
                {
                    ToolTip = 'Specifies the Delivery Type.';
                }
                field("1. Delivery Date"; Rec."1. Delivery Date")
                {
                    ToolTip = 'Specifies the first Delivery Date.';
                }
                field("Delivery Rhythm"; Rec."Delivery Rhythm")
                {
                    ToolTip = 'Specifies the Delivery Rhythm.';
                }
                field("Not activ"; Rec."Not activ")
                {
                    ToolTip = 'Specifies if Product Planning is not active.';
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

