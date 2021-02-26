/// <summary>
/// [price-list-wholesale]
/// Modules: 
/// </summary>
page 5079406 "BET FN Price Lists Lines"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Price Lists Lines';
    CardPageID = "BET FN Price List Line As Card";
    PageType = List;
    SourceTable = "BET FN Price List Ln Whl Sale";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Price List Code"; Rec."Price List Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price List Code.';
                }
                field("Pos."; Rec."Pos.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pos.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Order Proposal"; Rec."Order Proposal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Proposal.';
                }
                field("Size 1"; Rec."Size 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 1.';
                }
                field("Size 2"; Rec."Size 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 2.';
                }
                field("Size 3"; Rec."Size 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 3.';
                }
                field("Size 4"; Rec."Size 4")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 4.';
                }
                field("Size 5"; Rec."Size 5")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 5.';
                }
                field("Size 6"; Rec."Size 6")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 6.';
                }
                field("Size 7"; Rec."Size 7")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 7.';
                }
                field("Size 8"; Rec."Size 8")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 8.';
                }
                field("Size 9"; Rec."Size 9")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 9.';
                }
                field("Size 10"; Rec."Size 10")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 10.';
                }
                field("Size 11"; Rec."Size 11")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 11.';
                }
                field("Size 12"; Rec."Size 12")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 12.';
                }
                field("Size 13"; Rec."Size 13")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 13.';
                }
                field("Size 14"; Rec."Size 14")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 14.';
                }
                field("Size 15"; Rec."Size 15")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 15.';
                }
                field("Size 16"; Rec."Size 16")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 16.';
                }
                field("Size 17"; Rec."Size 17")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 17.';
                }
                field("Size 18"; Rec."Size 18")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 18.';
                }
                field("Size 19"; Rec."Size 19")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 19.';
                }
                field("Size 20"; Rec."Size 20")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size 20.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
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

