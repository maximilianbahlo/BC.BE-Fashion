page 5079256 "Supplier Condition"
{
    Caption = 'Supplier Condition';
    DataCaptionFields = "Source No.";
    PageType = Card;
    SourceTable = "Supplier Condition";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    Importance = Promoted;
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field(Season; Season)
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("Def. Order Type (fix)"; "Def. Order Type (fix)")
                {
                }
                field("Vendor Labelling"; "Vendor Labelling")
                {
                }
                field("Reducing Type"; "Reducing Type")
                {
                    Importance = Promoted;
                }
                field("1. Reduce %"; "1. Reduce %")
                {
                }
                field("2. Reduce %"; "2. Reduce %")
                {
                }
                field("3. Reduce %"; "3. Reduce %")
                {
                }
                field("4. Reduce %"; "4. Reduce %")
                {
                }
                field("5. Reduce %"; "5. Reduce %")
                {
                }
                field("Whole Reduce %"; "Whole Reduce %")
                {
                    Importance = Promoted;
                }
            }
            group(Details)
            {
                Caption = 'Details';
                field("Agent No."; "Agent No.")
                {
                }
                field("Duty free"; "Duty free")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                    Importance = Promoted;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                }
                field("Entry/Exit Point"; "Entry/Exit Point")
                {
                }
                field("Shipment Plan"; "Shipment Plan")
                {
                }
            }
        }
        area(factboxes)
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

