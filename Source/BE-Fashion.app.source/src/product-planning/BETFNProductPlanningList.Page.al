/// <summary>
/// [product-planning]
/// Modules: 
/// </summary>
page 5079306 "BET FN Product Planning List"
{
    // beterna CLI 09.12.2018 Feld "Product Group Code" im Zuge Upgrade BC 130 CU1 auskommentiert

    ApplicationArea = All;
    Caption = 'Product Plannings';
    CardPageID = "BET FN Product Planning";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Product Planning";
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
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Plan Type"; Rec."Plan Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Plan Type.';
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field(Division; Rec.Division)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Division.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Delivery Type"; Rec."Delivery Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Type.';
                }
                field("1. Delivery Date"; Rec."1. Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the first Delivery Date.';
                }
                field("Delivery Rhythm"; Rec."Delivery Rhythm")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Rhythm.';
                }
                field("Not activ"; Rec."Not activ")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Product Planning is not active.';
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
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

