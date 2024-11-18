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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Importance = Promoted;
                }
                field("EAN Type"; Rec."EAN Type")
                {
                    ToolTip = 'Specifies the EAN Type.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                    Editable = false;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Caption = 'Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                    ObsoleteTag = '23.1';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Caption = 'Vendor Item No.';
                }
                field(Season; Rec.Season)
                {
                    ToolTip = 'Specifies the Season.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ToolTip = 'Specifies the Lot Code.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Importance = Promoted;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ToolTip = 'Specifies the Statistic Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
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
                        ToolTip = 'Specifies the Lead Time Calculation.';
                        Importance = Promoted;
                    }
                    field("Vendor Colour"; Rec."Vendor Colour")
                    {
                        ToolTip = 'Specifies the Vendor Colour.';
                    }
                    field("Vendor Colour Desription"; Rec."Vendor Colour Desription")
                    {
                        ToolTip = 'Specifies the Description of the Vendor Colour.';
                    }
                    field("Vendor Size Run"; Rec."Vendor Size Run")
                    {
                        ToolTip = 'Specifies the Vendor Size Run.';
                    }
                    field("Vendor Size"; Rec."Vendor Size")
                    {
                        ToolTip = 'Specifies the Vendor Size.';
                    }
                    field("Currency Code"; Rec."Currency Code")
                    {
                        ToolTip = 'Specifies the Currency Code.';
                    }
                    field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                    {
                        ToolTip = 'Specifies the Unit Cost (LCY).';
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#33693 Pending removal - field not used anymore';
                        ObsoleteTag = '24.5';

                    }
                    field("Gross Sales Price (LCY)"; Rec."Gross Sales Price (LCY)")
                    {
                        ToolTip = 'Specifies the Gross Sales Price (LCY).';
                        Visible = false;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#33693 Pending removal - field not used anymore';
                        ObsoleteTag = '24.5';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
                    field("First Possible Order Date"; Rec."First Possible Order Date")
                    {
                        ToolTip = 'Specifies the First Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Last Possible Order Date"; Rec."Last Possible Order Date")
                    {
                        ToolTip = 'Specifies the Last Possible Order Date.';
                        Importance = Promoted;
                    }
                    field("Earliest Shipment Date"; Rec."Earliest Shipment Date")
                    {
                        ToolTip = 'Specifies the Earliest Shipment Date.';
                    }
                    field("Latest Shipment Date"; Rec."Latest Shipment Date")
                    {
                        ToolTip = 'Specifies the Latest Shipment Date.';
                    }
                    field(Inventory; Rec.Inventory)
                    {
                        ToolTip = 'Specifies the Inventory.';
                    }
                    field("Sales (Qty.)"; Rec."Sales (Qty.)")
                    {
                        ToolTip = 'Specifies the quantity of sales.';
                    }
                    field("Purchases (Qty.)"; Rec."Purchases (Qty.)")
                    {
                        ToolTip = 'Specifies the quantity of purchases.';
                    }
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1902175407; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part("BET FN Col Assi Picture Part"; "BET FN Col Assi Picture Part")
            {
                Visible = UseAssignedColours;
                SubPageLink = "Item No." = field("Item No."),
                              "Colour Code" = field("Colour Code");
            }
            part(Control1903326807; "Item Replenishment FactBox")
            {
                SubPageLink = "No." = field("Item No.");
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
        area(Navigation)
        {
            group("E&AN")
            {
                Caption = 'EAN';
                action("Ledger Entries")
                {
                    Caption = 'Ledger Entries';
                    ToolTip = 'Show Ledger Entries';
                    Image = LedgerEntries;
                    RunObject = page "BET FN EAN Remaining Quantity";
                    RunPageLink = "Item No." = field("Item No."),
                                  "Variant Code" = field("Variant Code"),
                                  Open = const(true);
                    RunPageView = sorting("Item No.", Open, "Variant Code", Positive, "Location Code", "Posting Date");
                    ShortcutKey = 'Ctrl+F7';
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

