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
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Source No."; Rec."Source No.")
                {
                    Visible = false;
                }
                field("Code"; Rec.Code)
                {
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                }
                field(Season; Rec.Season)
                {
                }
                field("Payment Terms Code"; Rec."Payment Terms Code")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'AB#29050: Fashion Valuta solution replaced by OPPLUS Valuta calculation.';
                    ObsoleteTag = '28.4';
                }
                field("Vendor Labelling"; Rec."Vendor Labelling")
                {
                }
                field("Reducing Type"; Rec."Reducing Type")
                {
                    Importance = Promoted;
                }
                field("1. Reduce %"; Rec."1. Reduce %")
                {
                }
                field("2. Reduce %"; Rec."2. Reduce %")
                {
                }
                field("3. Reduce %"; Rec."3. Reduce %")
                {
                }
                field("4. Reduce %"; Rec."4. Reduce %")
                {
                }
                field("5. Reduce %"; Rec."5. Reduce %")
                {
                }
                field("Whole Reduce %"; Rec."Whole Reduce %")
                {
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field("Agent No."; Rec."Agent No.")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#36047 Pending removal - replaced by field "BETFN Agent No" in the BE-terna Fashion Commission app (will be removed in 31.0)';
                    ObsoleteTag = '29.0';
                }
                field("Duty free"; Rec."Duty free")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                    Importance = Promoted;
                }
                field("Shipment Method Code"; Rec."Shipment Method Code")
                {
                }
                field("Entry/Exit Point"; Rec."Entry/Exit Point")
                {
                }
                field("Shipment Plan"; Rec."Shipment Plan")
                {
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

