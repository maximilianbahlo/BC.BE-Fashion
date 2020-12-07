/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
page 5232688 "BET FN In Season Subpage"
{
    // beterna FD 04.09.18  - Merge JF/ML-Erweiterungen
    // beterna KWE 22.07.2019 - ShowDetails() Aufruf angepasst

    Caption = 'Tracking';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group(Artikel)
            {
                Caption = 'Artikel';
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        ShowDetails();  // beterna JF FD 11.10.17
                    end;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Item No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Country/Region Code"; "Vendor Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Country/Region Code of the vendor.';
                }
                field(NOS; NOS)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Season Code"; "Season Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Code.';
                }
                field("Season Type"; "Season Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season Type.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field("Reference Price"; "Reference Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Reference Price.';
                    Caption = 'Reference Price';
                    Style = Strong;
                    StyleExpr = TRUE;
                }
            }
            group(Statistics)
            {
                Caption = 'Statistics';
                field("Last Reduction Date"; "Last Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Reduction Date.';
                }
                field("Last Restacking Date"; "Last Restacking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Restacking Date.';
                }
            }
            group("Whse. Receipts")
            {
                Caption = 'Whse. Receipts';
                field("First Receipt Date"; "First Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Receipt Date.';
                }
                field("Last Receipt Date"; "Last Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Receipt Date.';
                }
                field("Last Receipt Quantity"; "Last Receipt Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Receipt Quantity.';
                    DecimalPlaces = 0 : 5;
                }
            }
            group("Price History")
            {
                Caption = 'Price History';
                field("First Gross Sales Price"; "First Gross Sales Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Gross Sales Price.';
                }
                field("First Reduction Date"; "First Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Reduction Date.';
                }
                field("Gr. Sales Pr. after first Red."; "Gr. Sales Pr. after first Red.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price after the first reduction.';
                }
                field("Second Reduction Date"; "Second Reduction Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Second Reduction Date.';
                }
                field("Gr. Sales Pr. after sec. Red."; "Gr. Sales Pr. after sec. Red.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gross Sales Price after the second reduction.';
                }
                field("Realized Calculation"; "Realized Calculation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Realized Calculation.';
                    Caption = 'Realized Calculation Calendar Week';
                }
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure GetCurrRec(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        Reset();
        DeleteAll();
        Rec := ControllingMatrix_PT;
        Insert();
        if not FindFirst() then;
    end;

    local procedure ShowDetails()
    var
        Item_LT: Record Item;
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // beterna FD 04.09.18
        if Item_LT.Get("Item No.") then
            // beterna KWE 22.07.2019 - Aufruf angepasst
            ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
    end;
}

