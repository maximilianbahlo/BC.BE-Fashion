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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(Artikel)
            {
                Caption = 'Artikel';
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        ShowDetails();  // beterna JF FD 11.10.17
                    end;
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#31313 Pending removal - field will be replaced with field Vendor Item No. 50';
                    ObsoleteTag = '23.5';
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                {
                    ToolTip = 'Specifies the Country/Region Code of the vendor.';
                }
                field(NOS; Rec.NOS)
                {
                    ToolTip = 'Specifies if the Item is a "Never Out of Stock"-Item.';
                }
                field("Season Code"; Rec."Season Code")
                {
                    ToolTip = 'Specifies the Season Code.';
                }
                field("Season Type"; Rec."Season Type")
                {
                    ToolTip = 'Specifies the Season Type.';
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the Brand.';
                }
                field("Reference Price"; Rec."Reference Price")
                {
                    ToolTip = 'Specifies the Reference Price.';
                    Caption = 'Reference Price';
                    Style = Strong;
                    StyleExpr = true;
                }
            }
            group(Statistics)
            {
                Caption = 'Statistics';
                field("Last Reduction Date"; Rec."Last Reduction Date")
                {
                    ToolTip = 'Specifies the Last Reduction Date.';
                }
                field("Last Restacking Date"; Rec."Last Restacking Date")
                {
                    ToolTip = 'Specifies the Last Restacking Date.';
                }
            }
            group("Whse. Receipts")
            {
                Caption = 'Whse. Receipts';
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                    ToolTip = 'Specifies the First Receipt Date.';
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                    ToolTip = 'Specifies the Last Receipt Date.';
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    ToolTip = 'Specifies the Last Receipt Quantity.';
                    DecimalPlaces = 0 : 5;
                }
            }
            group("Price History")
            {
                Caption = 'Price History';
                field("First Gross Sales Price"; Rec."First Gross Sales Price")
                {
                    ToolTip = 'Specifies the First Gross Sales Price.';
                }
                field("First Reduction Date"; Rec."First Reduction Date")
                {
                    ToolTip = 'Specifies the First Reduction Date.';
                }
                field("Gr. Sales Pr. after first Red."; Rec."Gr. Sales Pr. after first Red.")
                {
                    ToolTip = 'Specifies the Gross Sales Price after the first reduction.';
                }
                field("Second Reduction Date"; Rec."Second Reduction Date")
                {
                    ToolTip = 'Specifies the Second Reduction Date.';
                }
                field("Gr. Sales Pr. after sec. Red."; Rec."Gr. Sales Pr. after sec. Red.")
                {
                    ToolTip = 'Specifies the Gross Sales Price after the second reduction.';
                }
                field("Realized Calculation"; Rec."Realized Calculation")
                {
                    ToolTip = 'Specifies the Realized Calculation.';
                    Caption = 'Realized Calculation Calendar Week';
                }
            }
        }
    }

    actions
    {
    }

    /// <summary>
    /// GetCurrRec.
    /// </summary>
    /// <param name="ControllingMatrix_PT">VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure GetCurrRec(var ControllingMatrix_PT: Record "BET FN In Season Ctrlg Mtx")
    begin
        Rec.Reset();
        Rec.DeleteAll();
        Rec := ControllingMatrix_PT;
        Rec.Insert();
        if not Rec.FindFirst() then;
    end;

    /// <summary>
    /// SetTemporaryRecord.
    /// </summary>
    /// <param name="BETFNInSeasonCtrlgMtx">Temporary VAR Record "BET FN In Season Ctrlg Mtx".</param>
    procedure SetTemporaryRecord(var BETFNInSeasonCtrlgMtx: Record "BET FN In Season Ctrlg Mtx" temporary)
    begin
        if not Rec.Get(BETFNInSeasonCtrlgMtx."Entry No.") then begin
            Rec.Init();
            Rec := BETFNInSeasonCtrlgMtx;
            Rec.Insert();
        end;
    end;

    local procedure ShowDetails()
    var
        Item_LT: Record Item;
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // beterna FD 04.09.18
        if Item_LT.Get(Rec."Item No.") then
            // beterna KWE 22.07.2019 - Aufruf angepasst
            ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
    end;
}

