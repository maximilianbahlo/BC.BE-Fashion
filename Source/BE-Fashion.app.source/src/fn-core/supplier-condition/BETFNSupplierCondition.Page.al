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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                    ToolTip = 'Specifies the Payment Terms Code.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("Def. Order Type (fix)"; Rec."Def. Order Type (fix)")
                {
                    ToolTip = 'Specifies the default Order Type (fix).';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#27081 Pending removal - field will be removed in the future.';
                    ObsoleteTag = '22.4';
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
                    ToolTip = 'Specifies the Vendor Labelling.';
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                    ToolTip = 'Specifies the Reducing Type.';
                    Importance = Promoted;
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                    ToolTip = 'Specifies the 1st percentage reduction.';
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                    ToolTip = 'Specifies the 2nd percentage reduction.';
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                    ToolTip = 'Specifies the 3rd percentage reduction.';
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                    ToolTip = 'Specifies the 4th percentage reduction.';
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                    ToolTip = 'Specifies the 5th percentage reduction.';
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                    ToolTip = 'Specifies the total percentage reduction.';
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
                }
                field("Duty free"; Rec."Duty free")
                {
                    ToolTip = 'Specifies the Duty free.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    Importance = Promoted;
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                    ToolTip = 'Specifies the Shipment Method Code.';
                }
                field("Entry/Exit Point"; Rec."Entry/Exit Point")
                {
                    ToolTip = 'Specifies the Entry/Exit Point.';
                }
                field("Shipment Plan"; Rec."Shipment Plan")
                {
                    ToolTip = 'Specifies the Shipment Plan.';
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

