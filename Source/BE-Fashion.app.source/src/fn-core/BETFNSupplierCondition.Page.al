/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079256 "BET FN Supplier Condition"
{

    Caption = 'Supplier Condition';
    DataCaptionFields = "Source No.", "Code";
    PageType = Card;
    SourceTable = "BET FN Supplier Condition";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Def. Order Type (fix)"; Rec."Def. Order Type (fix)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the default Order Type (fix).';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '22.4';
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Labelling.';
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reducing Type.';
                    Importance = Promoted;
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 1st percentage reduction.';
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 2nd percentage reduction.';
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 3rd percentage reduction.';
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 4th percentage reduction.';
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the 5th percentage reduction.';
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the total percentage reduction.';
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Duty free"; Rec."Duty free")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Duty free.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Importance = Promoted;
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Method Code.';
                }
                field("Entry/Exit Point"; Rec."Entry/Exit Point")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry/Exit Point.';
                }
                field("Shipment Plan"; Rec."Shipment Plan")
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

