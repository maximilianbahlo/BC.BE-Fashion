/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407709 "BET FN Item Journal Ext" extends "Item Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour.';
            }
            field("BET FN Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Colour Description.';
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size Run.';
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Size.';
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Statistic Colour Code.';
            }
            field("BET FN EAN Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the EAN Code.';
            }
            field("BET FN Item No. 2"; Rec."BET FN Item No 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Item No. 2';
            }
        }

        addafter("Reason Code")
        {
            field("BET FN Gross Sales Price LCY"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Gross Sales Price (LCY).';
            }
            field("BET FN Real Gs Sales Pr LCY"; Rec."BET FN Real Gs Sales Pr LCY")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Realized Gross Sales Price (LCY).';
            }
            field("BET FN Valuation Price"; Rec."BET FN Valuation Price")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Valuation Price.';
            }
        }

        addafter(Control22)
        {
            group("BET FN Item")
            {
                Caption = 'Item';
                field("BET FN PostingDate"; PostingDate_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Posting Date.';
                    Caption = 'Posting Date';
                }
                field("BET FN DocumentNo"; DocumentNo_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No.';
                    Caption = 'Document No.';
                }
                field("BET FN EntryType"; EntryType_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Entry Type.';
                    Caption = 'Entry Type';
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
                }
                field("BET FN LocationCode"; LocationCode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                    Caption = 'Location Code';
                    TableRelation = Location;
                }
                field("BET FN ScanField"; Barcode_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scanfield.';
                    Caption = 'Scan Field';

                    trigger OnValidate()
                    var
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        EAN_LT: Record "BET FN EAN";
                        IdentCard_LT: Record "BET FN Identification Card";
                        ItemJournalLine_LT: Record "Item Journal Line";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        VariantCode_L: Code[10];
                        Barcode_L: Code[20];
                        ItemNo_L: Code[20];
                        SourceTable_L: Integer;
                    begin
                        Clear(LastScanItemNo_G);
                        Clear(LastScanItemDescription_G);
                        Clear(LastScanSize_G);
                        Clear(LastScanColour_G);
                        Clear(LastScanColourText_G);
                        Clear(LastEAN_G);

                        if Barcode_G = '' then
                            exit;

                        if LocationCode_G = '' then
                            exit;

                        if PostingDate_G = 0D then
                            exit;

                        if DocumentNo_G = '' then
                            exit;

                        Clear(ItemJournalLine_LT);

                        Barcode_L := Barcode_G;  // beterna DAN 28.09.17
                        BarcodeScanMgt_LC.InsertEANFromBarcodeToItemJournalLine(Barcode_G, Cancel_G, LocationCode_G, PostingDate_G, DocumentNo_G, EntryType_G, Rec);

                        // beterna DAN 28.09.17..
                        SourceTable_L := BarcodeScanMgt_LC.CheckBarcode(Barcode_L, ItemNo_L, VariantCode_L);
                        if SourceTable_L = 0 then
                            exit;

                        case SourceTable_L of
                            Database::"BET FN EAN":
                                begin
                                    EAN_LT.Get(Barcode_L);
                                    LastScanItemNo_G := EAN_LT."Item No.";
                                    LastScanItemDescription_G := CopyStr(EAN_LT.Description, 1, MaxStrLen(LastScanItemDescription_G));
                                    LastScanSize_G := EAN_LT.Size;
                                    LastScanColour_G := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                                    LastEAN_G := EAN_LT.Code;
                                end;
                            Database::"BET FN Identification Card":
                                begin
                                    IdentCard_LT.Get(Barcode_L);
                                    LastScanItemNo_G := IdentCard_LT."Item No.";
                                    LastScanItemDescription_G := CopyStr(IdentCard_LT.Description, 1, MaxStrLen(LastScanItemDescription_G));
                                    LastScanSize_G := IdentCard_LT.Size;
                                    LastScanColour_G := IdentCard_LT.Colour;  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                                    LastEAN_G := IdentCard_LT."No.";
                                end;
                        end;

                        ColoursAssigned_LT.Get(LastScanItemNo_G, LastScanColour_G);
                        // ..beterna DAN 28.09.17
                        LastScanColourText_G := ColoursAssigned_LT."Colour Description";

                        ItemJournalLine_LT.Reset();
                        ItemJournalLine_LT.SetRange("Journal Template Name", Rec."Journal Template Name");
                        ItemJournalLine_LT.SetRange("Journal Batch Name", Rec."Journal Batch Name");
                        ItemJournalLine_LT.SetRange("Document No.", DocumentNo_G);
                        ItemJournalLine_LT.SetRange("Location Code", LocationCode_G);
                        ItemJournalLine_LT.SetRange("Posting Date", PostingDate_G);
                        // beterna DAN 28.09.17..
                        ItemJournalLine_LT.SetRange("Item No.", ItemNo_L);
                        ItemJournalLine_LT.SetRange("Variant Code", VariantCode_L);
                        // ..beterna DAN 28.09.17
                        ItemJournalLine_LT.CalcSums(Quantity);
                        QtyScannedLastSKU_G := ItemJournalLine_LT.Quantity;

                        // beterna DAN 28.09.17..
                        ItemJournalLine_LT.SetRange("Item No.");
                        ItemJournalLine_LT.SetRange("Variant Code");
                        // ..beterna DAN 28.09.17
                        ItemJournalLine_LT.CalcSums(Quantity);
                        QtyTotalScanned_G := ItemJournalLine_LT.Quantity;

                        Clear(Barcode_G);
                        Cancel_G := false;

                        CurrPage.Update(false);
                    end;
                }
                field("BET FN Cancel"; Cancel_G)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if item is cancelled.';
                    Caption = 'Cancel';
                }
                group("BET FN Information")
                {
                    Caption = 'Information';
                    field("BET FN LastScanItemNo"; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field("BET FN LastScanItemDescription"; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("BET FN LastScanColour"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field("BET FN LastScanSize"; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field("BET FN LastEAN"; LastEAN_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the EAN.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field("BET FN QtyScannedLastSKU"; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the quantity.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field("BET FN QtyTotalScanned"; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the total scanned quantity.';
                        BlankZero = true;
                        Caption = 'Total Qty. scanned';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Clear(LocationCode_G);
        Clear(PostingDate_G);
        Clear(DocumentNo_G);
        Clear(EntryType_G);
        Clear(LastScanItemNo_G);
        Clear(LastScanItemDescription_G);
        Clear(LastScanSize_G);
        Clear(LastScanColour_G);
        Clear(LastScanColourText_G);
        Clear(LastEAN_G);
        Clear(QtyScannedLastSKU_G);
        Clear(QtyTotalScanned_G);
        Clear(Barcode_G);
    end;

    var
        Cancel_G: Boolean;
        LastScanSize_G: Code[10];
        LocationCode_G: Code[10];
        Barcode_G: Code[20];
        DocumentNo_G: Code[20];
        LastEAN_G: Code[20];
        LastScanItemNo_G: Code[20];
        LastScanColour_G: Code[35];
        PostingDate_G: Date;
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        EntryType_G: Option;
        LastScanColourText_G: Text[50];
        LastScanItemDescription_G: Text[50];
}
