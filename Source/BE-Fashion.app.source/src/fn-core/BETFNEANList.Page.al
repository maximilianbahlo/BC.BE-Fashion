/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079221 "BET FN EAN List"
{
    // BEDAV USC 14.10.15 diverse Felder ein- und ausgeblendet
    // BEDADV YB 23.02.17 - Fashion Cloud

    ApplicationArea = All;
    Caption = 'EAN Codes';
    CardPageID = "BET FN EAN Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EAN";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Beschreibung; Item_GT.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Caption = 'Description';
                }
                field("EAN Type"; Rec."EAN Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Type.';
                }
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Lot Code.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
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
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Statistic Colour Code"; Rec."Statistic Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statistic Colour Code.';
                    Visible = false;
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
                field("Item_GT.Season"; Item_GT."BET FN Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                    Caption = 'Season Code';
                    Editable = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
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
            group("E&AN Card")
            {
                Caption = 'EAN Card';
                action("Ledger Entries")
                {
                    ApplicationArea = All;
                    Caption = 'Ledger Entries';
                    Tooltip = 'Show Ledger Entries';
                    Image = ItemLedger;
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

    trigger OnAfterGetRecord()
    begin
        if not Item_GT.Get(Rec."Item No.") then
            Clear(Item_GT);
    end;

    trigger OnOpenPage()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // [licensing]
        CheckLicence();
        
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
    /// Check if BE-Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}

