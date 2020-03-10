page 5079221 "EAN List"
{
    // BEDAV USC 14.10.15 diverse Felder ein- und ausgeblendet
    // BEDADV YB 23.02.17 - Fashion Cloud

    Caption = 'EAN List';
    CardPageID = "EAN Card";
    Editable = false;
    PageType = List;
    SourceTable = EAN;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Beschreibung; Item_GT.Description)
                {
                    Caption = 'Description';
                }
                field("EAN Type"; "EAN Type")
                {
                }
                field("Lot Code"; "Lot Code")
                {
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Vendor Colour"; "Vendor Colour")
                {
                }
                field("Vendor Colour Desription"; "Vendor Colour Desription")
                {
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Item_GT.Season"; Item_GT.Season)
                {
                    Caption = 'Season';
                    Editable = false;
                }
                field("Vendor No."; "Vendor No.")
                {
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
            group("E&AN Card")
            {
                Caption = 'E&AN Card';
                action("Ledger Entries")
                {
                    Caption = 'Ledger Entries';
                    Image = ItemLedger;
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

    trigger OnAfterGetRecord()
    begin
        if not Item_GT.Get("Item No.") then
            Clear(Item_GT);
    end;

    var
        Item_GT: Record Item;
}

