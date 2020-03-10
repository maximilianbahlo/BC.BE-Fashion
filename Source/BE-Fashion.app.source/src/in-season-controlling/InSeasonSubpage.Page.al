page 5232688 "In-Season Subpage"
{
    // beterna FD 04.09.18  - Merge JF/ML-Erweiterungen
    // beterna KWE 22.07.2019 - ShowDetails() Aufruf angepasst

    Caption = 'Tracking';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "In-Season Controlling Matrix";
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
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        ShowDetails();  // beterna JF FD 11.10.17
                    end;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Vendor Country/Region Code"; "Vendor Country/Region Code")
                {
                }
                field(NOS; NOS)
                {
                }
                field("Season Code"; "Season Code")
                {
                }
                field("Season Type"; "Season Type")
                {
                }
                field(Brand; Brand)
                {
                }
                field("Reference Price"; "Reference Price")
                {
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
                }
                field("Last Restacking Date"; "Last Restacking Date")
                {
                }
            }
            group("Whse. Receipts")
            {
                Caption = 'Whse. Receipts';
                field("First Receipt Date"; "First Receipt Date")
                {
                }
                field("Last Receipt Date"; "Last Receipt Date")
                {
                }
                field("Last Receipt Quantity"; "Last Receipt Quantity")
                {
                    DecimalPlaces = 0 : 5;
                }
            }
            group("Price History")
            {
                Caption = 'Price History';
                field("First Gross Sales Price"; "First Gross Sales Price")
                {
                }
                field("First Reduction Date"; "First Reduction Date")
                {
                }
                field("Gr. Sales Pr. after first Red."; "Gr. Sales Pr. after first Red.")
                {
                }
                field("Second Reduction Date"; "Second Reduction Date")
                {
                }
                field("Gr. Sales Pr. after sec. Red."; "Gr. Sales Pr. after sec. Red.")
                {
                }
                field("Realized Calculation"; "Realized Calculation")
                {
                    Caption = 'Realized Calculation Calendar Week';
                }
            }
        }
    }

    actions
    {
    }

    [Scope('OnPrem')]
    procedure GetCurrRec(var ControllingMatrix_PT: Record "In-Season Controlling Matrix")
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
        ItemFunctions_LC: Codeunit "Item Functions";
    begin
        // beterna FD 04.09.18
        if Item_LT.Get("Item No.") then
            // beterna KWE 22.07.2019 - Aufruf angepasst
            ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
    end;
}

