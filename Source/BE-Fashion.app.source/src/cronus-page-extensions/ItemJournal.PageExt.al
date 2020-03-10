pageextension 5407709 "Item Journal Ext" extends "Item Journal"
{
    layout
    {
        addafter("Variant Code")
        {
            field(Colour; Colour)
            {
            }
            field("Colour Description"; "Colour Description")
            {
            }
            field("Size Run"; "Size Run")
            {
            }
            field(Size; Size)
            {
            }
            field("Statistic Colour Code"; "Statistic Colour Code")
            {
            }
            field("EAN-Code"; "EAN-Code")
            {
            }
        }

        addafter("Reason Code")
        {
            field("Gross Sales Price (LCY)"; "Gross Sales Price (LCY)")
            {
            }
            field("Realized Gross Sales Price (L."; "Realized Gross Sales Price (L.")
            {
            }
            field("Valuation Price"; "Valuation Price")
            {
            }
        }

        addafter(Control22)
        {
            group(Item)
            {
                Caption = 'Item';
                field(PostingDate_G; PostingDate_G)
                {
                    Caption = 'Buchungsdatum';
                }
                field(DocumentNo_G; DocumentNo_G)
                {
                    Caption = 'Belegnr.';
                }
                field(EntryType_G; EntryType_G)
                {
                    Caption = 'Postenart';
                    OptionCaption = 'Purchase,Sale,Positive Adjmt.,Negative Adjmt.,Transfer,Consumption,Output, ,Assembly Consumption,Assembly Output';
                }
                field(LocationCode_G; LocationCode_G)
                {
                    Caption = 'Lagerort';
                    TableRelation = Location;
                }
                field(ScanField; Barcode_G)
                {
                    Caption = 'Scan Field';

                    trigger OnValidate()
                    var
                        EAN_LT: Record EAN;
                        ColoursAssigned_LT: Record "Colours Assigned";
                        ItemJournalLine_LT: Record "Item Journal Line";
                        IdentCard_LT: Record "Ident Card";
                        BarcodeScanMgt_LC: Codeunit "Barcode Scan Mgt.";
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
                            Database::EAN:
                                begin
                                    EAN_LT.Get(Barcode_L);
                                    LastScanItemNo_G := EAN_LT."Item No.";
                                    LastScanItemDescription_G := EAN_LT.Description;
                                    LastScanSize_G := EAN_LT.Size;
                                    LastScanColour_G := EAN_LT."Colour Code";  // BEDAV USC 26.10.15 anstatt "Vendor Colour"
                                    LastEAN_G := EAN_LT.Code;
                                end;
                            Database::"Ident Card":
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
                        ItemJournalLine_LT.SetRange("Journal Template Name", "Journal Template Name");
                        ItemJournalLine_LT.SetRange("Journal Batch Name", "Journal Batch Name");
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
                    Caption = 'Cancel';
                }
                group(Information)
                {
                    Caption = 'Information';
                    field(LastScanItemNo_G; LastScanItemNo_G)
                    {
                        Caption = 'Itemno.';
                        Editable = false;
                    }
                    field(LastScanItemDescription_G; LastScanItemDescription_G)
                    {
                        Caption = 'Itemdescription';
                        Editable = false;
                    }
                    field("LastScanColour_G + '  ' + LastScanColourText_G"; LastScanColour_G + '  ' + LastScanColourText_G)
                    {
                        Caption = 'Colour';
                        Editable = false;
                    }
                    field(LastScanSize_G; LastScanSize_G)
                    {
                        Caption = 'Size';
                        Editable = false;
                    }
                    field(LastEAN_G; LastEAN_G)
                    {
                        Caption = 'Barcode';
                        Editable = false;
                    }
                    field(QtyScannedLastSKU_G; QtyScannedLastSKU_G)
                    {
                        BlankZero = true;
                        Caption = 'Qty. last SKU scanned from User';
                        DecimalPlaces = 0 : 2;
                        Editable = false;
                    }
                    field(QtyTotalScanned_G; QtyTotalScanned_G)
                    {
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
