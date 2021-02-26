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
            field(Colour; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
            }
            field("Colour Description"; Rec."BET FN Colour Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Description.';
            }
            field("Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
            }
            field(Size; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field("Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Statistic Colour Code.';
            }
            field("EAN-Code"; Rec."BET FN EAN Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the EAN-Code.';
            }
        }

        addafter("Reason Code")
        {
            field("Gross Sales Price (LCY)"; Rec."BET FN Gross Sales Price LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Gross Sales Price (LCY).';
            }
            field("Realized Gross Sales Price (L."; Rec."BET FN Real Gs Sales Pr LCY")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Realized Gross Sales Price (LCY).';
            }
            field("Valuation Price"; Rec."BET FN Valuation Price")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Valuation Price.';
            }
        }

        addafter(Control22)
        {
            group(Item)
            {
                Caption = 'Item';
                field(PostingDate_G; PostingDate_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posting Date.';
                    Caption = 'Posting Date';
                }
                field(DocumentNo_G; DocumentNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Caption = 'Document No.';
                }
                field(EntryType_G; EntryType_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Entry Type.';
                    Caption = 'Entry Type';
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
                }
                field(LocationCode_G; LocationCode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Caption = 'Location Code';
                    TableRelation = Location;
                }
                field(ScanField; Barcode_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Scanfield.';
                    Caption = 'Scan Field';

                    trigger OnValidate()
                    var
                        EAN_LT: Record "BET FN EAN";
                        ColoursAssigned_LT: Record "BET FN Colours Assigned";
                        ItemJournalLine_LT: Record "Item Journal Line";
                        IdentCard_LT: Record "BET FN Identification Card";
                        BarcodeScanMgt_LC: Codeunit "BET FN Barcode Scan Mgt";
                        ItemNo_L: Code[20];
                        VariantCode_L: Code[10];
                        Barcode_L: Code[20];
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
                                    LastScanItemDescription_G := EAN_LT.Description;
                                    LastScanSize_G := EAN_LT.Size;
                                    LastScanColour_G := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                                    LastEAN_G := EAN_LT.Code;
                                end;
                            Database::"BET FN Identification Card":
                                begin
                                    IdentCard_LT.Get(Barcode_L);
                                    LastScanItemNo_G := IdentCard_LT."Item No.";
                                    LastScanItemDescription_G := IdentCard_LT.Description;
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

                        CurrPage.Update();
                    end;
                }
                field(Cancel_G; Cancel_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if item is cancelled.';
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Caption = 'Item No.';
                        Editable = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Caption = 'Item Description';
                        Editable = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Colour.';
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Size.';
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the EAN.';
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the quantity.';
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the total scanned quantity.';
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
        Barcode_G: Code[20];
        Cancel_G: Boolean;
        LastScanItemNo_G: Code[20];
        LastScanItemDescription_G: Text[50];
        LastScanSize_G: Code[10];
        LastScanColour_G: Code[35];
        LastScanColourText_G: Text[50];
        LastEAN_G: Code[20];
        QtyScannedLastSKU_G: Decimal;
        QtyTotalScanned_G: Decimal;
        LocationCode_G: Code[10];
        PostingDate_G: Date;
        DocumentNo_G: Code[20];
        EntryType_G: Option;
}
