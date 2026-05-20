/// <summary>
/// [product-planning]
/// OBSOLETE: Replaced by "Product Delivery Planning List"
/// Modules: 
/// </summary>
page 5079306 "BET FN Product Planning List"
{

    ApplicationArea = All;
    Caption = 'Product Plannings (Obsolete)';
    CardPageId = "BET FN Product Planning";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Product Planning";
    UsageCategory = None;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'Replaced by "Product Delivery Planning List" (Page 5594148).';
    ObsoleteTag = '27.6';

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
                field(Season; Rec.Season)
                {
                }
                field("Plan Type"; Rec."Plan Type")
                {
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field(Division; Rec.Division)
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Delivery Type"; Rec."Delivery Type")
                {
                }
                field("1. Delivery Date"; Rec."1. Delivery Date")
                {
                }
                field("Delivery Rhythm"; Rec."Delivery Rhythm")
                {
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

