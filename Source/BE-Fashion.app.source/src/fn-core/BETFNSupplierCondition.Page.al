/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079256 "BET FN Supplier Condition"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Supplier Condition';
    DataCaptionFields = "Source No.";
    PageType = Card;
    SourceTable = "BET FN Supplier Condition";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; "Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Def. Order Type (fix)"; "Def. Order Type (fix)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Order Type (fix).';
                }
                field("Vendor Labelling"; "Vendor Labelling")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Labelling.';
                }
                field("Reducing Type"; "Reducing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reducing Type.';
                    Importance = Promoted;
                }
                field("1. Reduce %"; "1. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1st percentage reduction.';
                }
                field("2. Reduce %"; "2. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2nd percentage reduction.';
                }
                field("3. Reduce %"; "3. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3rd percentage reduction.';
                }
                field("4. Reduce %"; "4. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4th percentage reduction.';
                }
                field("5. Reduce %"; "5. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5th percentage reduction.';
                }
                field("Whole Reduce %"; "Whole Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total percentage reduction.';
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Duty free"; "Duty free")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duty free.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Importance = Promoted;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Code.';
                }
                field("Entry/Exit Point"; "Entry/Exit Point")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry/Exit Point.';
                }
                field("Shipment Plan"; "Shipment Plan")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Plan.';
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

