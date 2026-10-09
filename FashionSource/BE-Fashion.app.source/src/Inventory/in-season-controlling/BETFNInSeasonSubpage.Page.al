/// <summary>
/// [in-season-controlling]
/// Modules: 
/// </summary>
page 5232688 "BET FN In Season Subpage"
{

    Caption = 'Tracking';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN In Season Ctrlg Mtx";
    SourceTableTemporary = true;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Item" = r;


    layout
    {
        area(Content)
        {
            group(Artikel)
            {
                Caption = 'Artikel';
                field("Item No."; Rec."Item No.")
                {
                    DrillDown = true;

                    trigger OnDrillDown()
                    begin
                        ShowDetails();
                    end;
                }
                field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Vendor Country/Region Code"; Rec."Vendor Country/Region Code")
                {
                }
                field(NOS; Rec.NOS)
                {
                }
                field("Season Code"; Rec."Season Code")
                {
                }
                field("Season Type Enum"; Rec.SeasonType)
                {
                }
#pragma warning disable AL0432
                field("Season Type"; Rec."Season Type")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '28.4';
                    ObsoleteReason = 'Replaced by field Season Type Enum. Use Season Type Enum instead.';
                }
#pragma warning restore AL0432
                field(Brand; Rec.Brand)
                {
                }
                field("Reference Price"; Rec."Reference Price")
                {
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
                }
                field("Last Restacking Date"; Rec."Last Restacking Date")
                {
                }
            }
            group("Whse. Receipts")
            {
                Caption = 'Whse. Receipts';
                field("First Receipt Date"; Rec."First Receipt Date")
                {
                }
                field("Last Receipt Date"; Rec."Last Receipt Date")
                {
                }
                field("Last Receipt Quantity"; Rec."Last Receipt Quantity")
                {
                    DecimalPlaces = 0 : 5;
                }
            }
            group("Price History")
            {
                Caption = 'Price History';
                field("First Gross Sales Price"; Rec."First Gross Sales Price")
                {
                }
                field("First Reduction Date"; Rec."First Reduction Date")
                {
                }
                field("Gr. Sales Pr. after first Red."; Rec."Gr. Sales Pr. after first Red.")
                {
                }
                field("Second Reduction Date"; Rec."Second Reduction Date")
                {
                }
                field("Gr. Sales Pr. after sec. Red."; Rec."Gr. Sales Pr. after sec. Red.")
                {
                }
                field("Realized Calculation"; Rec."Realized Calculation")
                {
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
        if Item_LT.Get(Rec."Item No.") then
            ItemFunctions_LC.OpenItemDetailsPage(Item_LT);
    end;
}

