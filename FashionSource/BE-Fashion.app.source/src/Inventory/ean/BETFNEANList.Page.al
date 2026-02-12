/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079221 "BET FN EAN List"
{
    // BEDADV YB 23.02.17 - Fashion Cloud

    ApplicationArea = All;
    Caption = 'EAN Codes';
    CardPageId = "BET FN EAN Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EAN";
    UsageCategory = None;
    AdditionalSearchTerms = 'EAN; GTIN; UPC; EAN Code; GTIN Code; UPC Code; EAN Codes; GTIN Codes; UPC Codes';
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = '#38558: BET FN EAN table is replaced by Item Reference table. All source code must be changed to use the Item Reference table.';
    ObsoleteTag = '26.3';
    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field(Beschreibung; Item_GT.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Caption = 'Description';
                }
                field("EAN Type"; Rec."EAN Type")
                {
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                }
                field("Vendor Colour"; Rec."Vendor Colour")
                {
                }
                field("Vendor Colour Desription"; Rec."Vendor Colour Desription")
                {
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Item_GT.Season"; Item_GT."BET FN Season")
                {
                    Caption = 'Season Code';
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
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
            group("E&AN Card")
            {
                Caption = 'EAN Card';
                action("Ledger Entries")
                {
                    Caption = 'Ledger Entries';
                    ToolTip = 'Show Ledger Entries';
                    Image = ItemLedger;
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

    trigger OnAfterGetRecord()
    begin
        if not Item_GT.Get(Rec."Item No.") then
            Clear(Item_GT);
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Item Picture Level" = BETFNFashionSetup."Item Picture Level"::"Assigned Colours" then
            UseAssignedColours := true
        else
            UseAssignedColours := false;
    end;

    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Item_GT: Record Item;
        UseAssignedColours: Boolean;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    [Obsolete('#39910 Pending removal - Remove. Use CheckLicense() in CU "BET FN License Check Mgt"', '27.0')]
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

