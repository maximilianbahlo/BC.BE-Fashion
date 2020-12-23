/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079220 "BET FN EAN Card"
{
    // BEDAV USC 14.10.15 diverse Felder ein- und ausgeblendet

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EAN Card';
    DataCaptionFields = "Code", "Item No.";
    Editable = false;
    PageType = Card;
    SourceTable = "BET FN EAN";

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

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Importance = Promoted;
                }
                field("EAN Type"; "EAN Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Type.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Caption = 'Vendor Item No.';
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Lot Code"; "Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Importance = Promoted;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; "Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
            }
            group("Order")
            {
                Caption = 'Purchase Order';
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Lead Time Calculation"; "Lead Time Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lead Time Calculation.';
                        Importance = Promoted;
                    }
                    field("Vendor Colour"; "Vendor Colour")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Colour.';
                    }
                    field("Vendor Colour Desription"; "Vendor Colour Desription")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description of the Vendor Colour.';
                    }
                    field("Vendor Size Run"; "Vendor Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Size Run.';
                    }
                    field("Vendor Size"; "Vendor Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Size.';
                    }
                    field("Currency Code"; "Currency Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Currency Code.';
                    }
                    field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit Cost (LCY).';
                    }
                    field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Gross Sales Price (LCY).';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("First Possible Order Date"; "First Possible Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the First Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Last Possible Order Date"; "Last Possible Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Earliest Shipment Date"; "Earliest Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Earliest Shipment Date.';
                    }
                    field("Latest Shipment Date"; "Latest Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Latest Shipment Date.';
                    }
                    field(Inventory; Inventory)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Inventory.';
                    }
                    field("Sales (Qty.)"; "Sales (Qty.)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of sales.';
                    }
                    field("Purchases (Qty.)"; "Purchases (Qty.)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of purchases.';
                    }
                }
            }
        }
        area(factboxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
                Visible = true;
            }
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
        area(navigation)
        {
            group("E&AN")
            {
                Caption = 'E&AN';
                action("Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger Entries';
                    Tooltip = 'Show Ledger Entries';
                    Image = LedgerEntries;
                    RunObject = Page "BET FN EAN Remaining Quantity";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  Open = CONST(true),
                                  "BET FN Identification Nos Type" = CONST(EAN);
                    RunPageView = SORTING("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ShortCutKey = 'Ctrl+F7';
                }
            }
        }
    }
}

