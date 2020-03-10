page 5079220 "EAN Card"
{
    // BEDAV USC 14.10.15 diverse Felder ein- und ausgeblendet

    Caption = 'EAN Card';
    DataCaptionFields = "Code", "Item No.";
    Editable = false;
    PageType = Card;
    SourceTable = EAN;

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

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Item No."; "Item No.")
                {
                    Importance = Promoted;
                }
                field("EAN Type"; "EAN Type")
                {
                }
                field(Description; Description)
                {
                    Importance = Promoted;
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Caption = 'Vendor Item No.';
                }
                field(Season; Season)
                {
                }
                field("Lot Code"; "Lot Code")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Importance = Promoted;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
            }
            group("Order")
            {
                Caption = 'Order';
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Lead Time Calculation"; "Lead Time Calculation")
                    {
                        Importance = Promoted;
                    }
                    field("Vendor Colour"; "Vendor Colour")
                    {
                    }
                    field("Vendor Colour Desription"; "Vendor Colour Desription")
                    {
                    }
                    field("Vendor Size Run"; "Vendor Size Run")
                    {
                    }
                    field("Vendor Size"; "Vendor Size")
                    {
                    }
                    field("Currency Code"; "Currency Code")
                    {
                    }
                    field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                    {
                    }
                    field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
                    {
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("First Possible Order Date"; "First Possible Order Date")
                    {
                        Importance = Promoted;
                    }
                    field("Last Possible Order Date"; "Last Possible Order Date")
                    {
                        Importance = Promoted;
                    }
                    field("Earliest Shipment Date"; "Earliest Shipment Date")
                    {
                    }
                    field("Latest Shipment Date"; "Latest Shipment Date")
                    {
                    }
                    field(Inventory; Inventory)
                    {
                    }
                    field("Sales (Qty.)"; "Sales (Qty.)")
                    {
                    }
                    field("Purchases (Qty.)"; "Purchases (Qty.)")
                    {
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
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
        area(navigation)
        {
            group("E&AN")
            {
                Caption = 'E&AN';
                action("Ledger Entries")
                {
                    Caption = 'Ledger Entries';
                    RunObject = Page "EAN Remaining Quantity";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  Open = CONST(true),
                                  "Ident Numbers Type" = CONST(EAN);
                    RunPageView = SORTING("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ShortCutKey = 'Ctrl+F7';
                }
            }
        }
    }
}

