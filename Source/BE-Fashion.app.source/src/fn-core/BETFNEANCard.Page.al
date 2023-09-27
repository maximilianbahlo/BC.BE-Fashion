/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079220 "BET FN EAN Card"
{
    // BEDAV USC 14.10.15 diverse Felder ein- und ausgeblendet

    Caption = 'EAN Card';
    DataCaptionFields = "Code", "Item No.";
    Editable = false;
    PageType = Card;
    SourceTable = "BET FN EAN";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Importance = Promoted;
                }
                field("EAN Type"; Rec."EAN Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                    Caption = 'Vendor Item No.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Importance = Promoted;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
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
                    field("Lead Time Calculation"; Rec."Lead Time Calculation")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Lead Time Calculation.';
                        Importance = Promoted;
                    }
                    field("Vendor Colour"; Rec."Vendor Colour")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Colour.';
                    }
                    field("Vendor Colour Desription"; Rec."Vendor Colour Desription")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description of the Vendor Colour.';
                    }
                    field("Vendor Size Run"; Rec."Vendor Size Run")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Size Run.';
                    }
                    field("Vendor Size"; Rec."Vendor Size")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Size.';
                    }
                    field("Currency Code"; Rec."Currency Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Currency Code.';
                    }
                    field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Unit Cost (LCY).';
                    }
                    field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Gross Sales Price (LCY).';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("First Possible Order Date"; Rec."First Possible Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the First Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Last Possible Order Date"; Rec."Last Possible Order Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Last Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Earliest Shipment Date"; Rec."Earliest Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Earliest Shipment Date.';
                    }
                    field("Latest Shipment Date"; Rec."Latest Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Latest Shipment Date.';
                    }
                    field(Inventory; Rec.Inventory)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Inventory.';
                    }
                    field("Sales (Qty.)"; Rec."Sales (Qty.)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity of sales.';
                    }
                    field("Purchases (Qty.)"; Rec."Purchases (Qty.)")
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
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                ApplicationArea = All;
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = FIELD("Item No."),
                              "Colour Code" = Field("Colour Code");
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
                Caption = 'EAN';
                action("Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger Entries';
                    Tooltip = 'Show Ledger Entries';
                    Image = LedgerEntries;
                    RunObject = Page "BET FN EAN Remaining Quantity";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                  "Variant Code" = FIELD("Variant Code"),
                                  Open = CONST(true);
                    RunPageView = SORTING("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ShortCutKey = 'Ctrl+F7';
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
}

