/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5079392 "BET FN Physical Invt Rcdg Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Stock Shlf Prot Ent" = ri,
                      tabledata "BET FN Stock Shlf Prot Ln" = ri,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = rmi,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Lot No. Information" = r,
                      tabledata "Phys. Invt. Record Line" = rmi,
                      tabledata "Serial No. Information" = r;

    var
        SizeCode_G: Code[10];
        SizeRunCode_G: Code[10];
        ItemNo_G: Code[20];
        ColourCode_G: Code[35];
        DestinationNotFoundErr: Label 'Destination not found.';
        Description_G: Text[30];

    procedure RecordIntoItemJournalLine(ItemJournalLine_PT: Record "Item Journal Line"; Barcode_P: Code[18]; Multiplicator_P: Decimal)
    var
        ItemReference: Record "Item Reference";
        ItemJournalLine_LT: Record "Item Journal Line";
        LineNo_L: Integer;
        MoreThanOneLineFoundForBarcodeMsg: Label 'More than one line found for Barcode %1.', Comment = '%1';
        BarcodeType_L: Enum "BET FN Identification Nos Type";
    begin
        if (ItemJournalLine_PT."Journal Template Name" = '') or (ItemJournalLine_PT."Journal Batch Name" = '') then
            Error(DestinationNotFoundErr);

        ItemJournalLine_LT.Reset();
        ItemJournalLine_LT.SetRange("Journal Template Name", ItemJournalLine_PT."Journal Template Name");
        ItemJournalLine_LT.SetRange("Journal Batch Name", ItemJournalLine_PT."Journal Batch Name");
        if ItemJournalLine_LT.Find('+') then
            LineNo_L := ItemJournalLine_LT."Line No."
        else
            LineNo_L := 0;

        ItemJournalLine_LT.SetRange("Location Code", ItemJournalLine_PT."Location Code");

        if CheckBarcode(Barcode_P, BarcodeType_L) then begin
            case BarcodeType_L of
                BarcodeType_L::Default:
                    begin
                        ItemJournalLine_LT.SetRange("Item No.", Barcode_P);
                        ItemJournalLine_LT.SetRange("BET FN Ident Nos Type Enum", ItemJournalLine_LT."BET FN Ident Nos Type Enum"::Default);
                    end;
                BarcodeType_L::"Single Ident":
                    begin
                        ItemJournalLine_LT.SetRange("Serial No.", Barcode_P);
                        ItemJournalLine_LT.SetRange("BET FN Ident Nos Type Enum", ItemJournalLine_LT."BET FN Ident Nos Type Enum"::"Single Ident");
                    end;
                BarcodeType_L::"Group Ident":
                    begin
                        ItemJournalLine_LT.SetRange("Lot No.", Barcode_P);
                        ItemJournalLine_LT.SetRange("BET FN Ident Nos Type Enum", ItemJournalLine_LT."BET FN Ident Nos Type Enum"::"Group Ident");
                    end;
                BarcodeType_L::GTIN:
                    begin
                        ItemReference.Reset();
                        ItemReference.BETFNSetGTINReferenceTypeFilter();
                        ItemReference.SetRange("Reference No.", Barcode_P);
                        ItemReference.FindFirst();  // must exist

                        ItemJournalLine_LT.SetRange("Item No.", ItemReference."Item No.");
                        ItemJournalLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
                        ItemJournalLine_LT.SetRange("BET FN Ident Nos Type Enum", ItemJournalLine_LT."BET FN Ident Nos Type Enum"::GTIN);
                    end;
            end;

            if ItemJournalLine_LT.Find('-') then begin
                if ItemJournalLine_LT.Next() = 0 then begin
                    ItemJournalLine_LT.Validate("Qty. (Phys. Inventory)", ItemJournalLine_LT."Qty. (Phys. Inventory)" + Multiplicator_P);
                    ItemJournalLine_LT.Modify();
                end else
                    Message('%1', MoreThanOneLineFoundForBarcodeMsg);
            end else begin
                ItemJournalLine_LT.Init();
                LineNo_L := LineNo_L + 10000;
                ItemJournalLine_LT."Journal Template Name" := ItemJournalLine_PT."Journal Template Name";
                ItemJournalLine_LT."Journal Batch Name" := ItemJournalLine_PT."Journal Batch Name";
                ItemJournalLine_LT."Line No." := LineNo_L;
                ItemJournalLine_LT."Posting Date" := ItemJournalLine_PT."Posting Date";
                ItemJournalLine_LT."Document No." := ItemJournalLine_PT."Document No.";
                ItemJournalLine_LT."Phys. Inventory" := true;
                ItemJournalLine_LT."Location Code" := ItemJournalLine_PT."Location Code";
                ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Positive Adjmt.";
                ItemJournalLine_LT."Unit Amount" := ItemJournalLine_LT."Unit Cost";

                case BarcodeType_L of
                    BarcodeType_L::Default:
                        ItemJournalLine_LT.Validate("Item No.", Barcode_P);
                    BarcodeType_L::"Single Ident":
                        ItemJournalLine_LT.Validate("Serial No.", Barcode_P);
                    BarcodeType_L::"Group Ident":
                        ItemJournalLine_LT.Validate("Lot No.", Barcode_P);
                    BarcodeType_L::GTIN:
                        ItemJournalLine_LT.Validate("BET FN GTIN Code", Barcode_P);
                end;

                ItemJournalLine_LT.Validate("Qty. (Calculated)", 0);
                ItemJournalLine_LT.Validate("Qty. (Phys. Inventory)", Multiplicator_P);
                ItemJournalLine_LT.Insert();
            end;
        end else begin
            ItemJournalLine_LT.Init();
            LineNo_L := LineNo_L + 10000;
            ItemJournalLine_LT."Journal Template Name" := ItemJournalLine_PT."Journal Template Name";
            ItemJournalLine_LT."Journal Batch Name" := ItemJournalLine_PT."Journal Batch Name";
            ItemJournalLine_LT."Line No." := LineNo_L;
            ItemJournalLine_LT."Posting Date" := ItemJournalLine_PT."Posting Date";
            ItemJournalLine_LT."Document No." := ItemJournalLine_PT."Document No.";
            ItemJournalLine_LT."Phys. Inventory" := true;
            ItemJournalLine_LT."Location Code" := ItemJournalLine_PT."Location Code";
            ItemJournalLine_LT."Entry Type" := ItemJournalLine_LT."Entry Type"::"Positive Adjmt.";
            ItemJournalLine_LT."Unit Amount" := ItemJournalLine_LT."Unit Cost";
            ItemJournalLine_LT."BET FN GTIN Code" := Barcode_P;
            ItemJournalLine_LT."Qty. (Phys. Inventory)" := Multiplicator_P;
            ItemJournalLine_LT.Insert();
        end;
    end;

    procedure RecordIntoPhysInvRecordingLine(PhysInvRecordingLine_PT: Record "Phys. Invt. Record Line"; Barcode_P: Code[18]; Multiplicator_P: Decimal): Boolean
    var
        ItemReference: Record "Item Reference";
        PhysInvRecordingLine_LT: Record "Phys. Invt. Record Line";
        LineNo_L: Integer;
        BarcodeType_L: Enum "BET FN Identification Nos Type";
    begin
        if (PhysInvRecordingLine_PT."Order No." = '') or (PhysInvRecordingLine_PT."Recording No." = 0) then
            Error(DestinationNotFoundErr);

        PhysInvRecordingLine_LT.Reset();
        PhysInvRecordingLine_LT.SetRange("Order No.", PhysInvRecordingLine_PT."Order No.");
        PhysInvRecordingLine_LT.SetRange("Recording No.", PhysInvRecordingLine_PT."Recording No.");
        if PhysInvRecordingLine_LT.Find('+') then
            LineNo_L := PhysInvRecordingLine_LT."Line No.";

        if CheckBarcode(Barcode_P, BarcodeType_L) then begin
            PhysInvRecordingLine_LT.Reset();
            PhysInvRecordingLine_LT.SetRange("Order No.", PhysInvRecordingLine_PT."Order No.");
            PhysInvRecordingLine_LT.SetRange("Recording No.", PhysInvRecordingLine_PT."Recording No.");
            PhysInvRecordingLine_LT.SetRange("Location Code", PhysInvRecordingLine_PT."Location Code");
            PhysInvRecordingLine_LT.SetRange("Shelf No.", PhysInvRecordingLine_PT."Shelf No.");
            case BarcodeType_L of
                BarcodeType_L::Default:
                    PhysInvRecordingLine_LT.SetRange("Item No.", Barcode_P);
                BarcodeType_L::"Single Ident":
                    PhysInvRecordingLine_LT.SetRange("Serial No.", Barcode_P);
                BarcodeType_L::"Group Ident":
                    PhysInvRecordingLine_LT.SetRange("Lot No.", Barcode_P);
                BarcodeType_L::GTIN:
                    begin
                        ItemReference.Reset();
                        ItemReference.BETFNSetGTINReferenceTypeFilter();
                        ItemReference.SetRange("Reference No.", Barcode_P);

                        if ItemReference.FindFirst() then begin
                            PhysInvRecordingLine_LT.SetRange("Item No.", ItemReference."Item No.");
                            PhysInvRecordingLine_LT.SetRange("Variant Code", ItemReference."Variant Code");
                        end;
                    end;
            end;

            if not (PhysInvRecordingLine_LT.FindSet() and (PhysInvRecordingLine_LT.Next() = 0)) then begin
                PhysInvRecordingLine_LT.Init();
                LineNo_L := LineNo_L + 10000;
                PhysInvRecordingLine_LT."Order No." := PhysInvRecordingLine_PT."Order No.";
                PhysInvRecordingLine_LT."Recording No." := PhysInvRecordingLine_PT."Recording No.";
                PhysInvRecordingLine_LT."Line No." := LineNo_L;
                case BarcodeType_L of
                    BarcodeType_L::Default:
                        PhysInvRecordingLine_LT.Validate("Item No.", Barcode_P);
                    BarcodeType_L::"Single Ident":
                        PhysInvRecordingLine_LT.Validate("Serial No.", Barcode_P);
                    BarcodeType_L::"Group Ident":
                        PhysInvRecordingLine_LT.Validate("Lot No.", Barcode_P);
                    BarcodeType_L::GTIN:
                        begin
                            ItemReference.Reset();
                            ItemReference.BETFNSetGTINReferenceTypeFilter();
                            ItemReference.SetRange("Reference No.", Barcode_P);

                            if ItemReference.FindFirst() then begin
                                PhysInvRecordingLine_LT.Validate("Item No.", ItemReference."Item No.");
                                PhysInvRecordingLine_LT.Validate("Variant Code", ItemReference."Variant Code");
                                PhysInvRecordingLine_LT."BET FN GTIN Code" := Barcode_P;
                            end;
                        end;
                end;
                PhysInvRecordingLine_LT."Location Code" := PhysInvRecordingLine_PT."Location Code";
                PhysInvRecordingLine_LT."Shelf No." := PhysInvRecordingLine_PT."Shelf No.";
                PhysInvRecordingLine_LT.Insert();
            end;

            PhysInvRecordingLine_LT.Validate(Quantity, PhysInvRecordingLine_LT.Quantity + Multiplicator_P);
            PhysInvRecordingLine_LT.Modify();
        end else begin
            PhysInvRecordingLine_LT.Reset();
            PhysInvRecordingLine_LT.SetRange("Order No.", PhysInvRecordingLine_PT."Order No.");
            PhysInvRecordingLine_LT.SetRange("Recording No.", PhysInvRecordingLine_PT."Recording No.");
            PhysInvRecordingLine_LT.SetRange("Location Code", PhysInvRecordingLine_PT."Location Code");
            PhysInvRecordingLine_LT.SetRange("Shelf No.", PhysInvRecordingLine_PT."Shelf No.");
            PhysInvRecordingLine_LT.SetRange("BET FN Item Category Code", Barcode_P);
            if not PhysInvRecordingLine_LT.FindSet() and (PhysInvRecordingLine_LT.Next() = 0) then begin
                PhysInvRecordingLine_LT.Init();
                LineNo_L := LineNo_L + 10000;
                PhysInvRecordingLine_LT."Order No." := PhysInvRecordingLine_PT."Order No.";
                PhysInvRecordingLine_LT."Recording No." := PhysInvRecordingLine_PT."Recording No.";
                PhysInvRecordingLine_LT."Line No." := LineNo_L;
                PhysInvRecordingLine_LT."Location Code" := PhysInvRecordingLine_PT."Location Code";
                PhysInvRecordingLine_LT."Shelf No." := PhysInvRecordingLine_PT."Shelf No.";
                PhysInvRecordingLine_LT."BET FN Item Category Code" := Barcode_P;
                PhysInvRecordingLine_LT.Insert();
            end;

            PhysInvRecordingLine_LT.Quantity := PhysInvRecordingLine_LT.Quantity + Multiplicator_P;
            PhysInvRecordingLine_LT.Modify();
        end;
    end;

    procedure RecordIntoStocktShelfProtEntry(StocktShelfProtEntry_PT: Record "BET FN Stock Shlf Prot Ent"; Barcode_P: Code[18]; Multiplicator_P: Decimal): Boolean
    var
        StocktShelfProtEntry_LT: Record "BET FN Stock Shlf Prot Ent";
        StocktShelfProtLine_LT: Record "BET FN Stock Shlf Prot Ln";
        LineNo_L: Integer;
        BarcodeType: Enum "BET FN Identification Nos Type";
    begin
        if StocktShelfProtEntry_PT."Document No." = '' then
            Error(DestinationNotFoundErr);

        StocktShelfProtLine_LT.Reset();
        StocktShelfProtLine_LT.SetRange("Document No.", StocktShelfProtEntry_PT."Document No.");
        StocktShelfProtLine_LT.SetRange("Shelf/Bin No.", StocktShelfProtEntry_PT."Shelf/Bin No.");
        if not StocktShelfProtLine_LT.FindFirst() then begin
            StocktShelfProtLine_LT.Init();
            StocktShelfProtLine_LT."Document No." := StocktShelfProtEntry_PT."Document No.";
            StocktShelfProtLine_LT."Shelf/Bin No." := StocktShelfProtEntry_PT."Shelf/Bin No.";
            StocktShelfProtLine_LT.Insert();
        end;

        StocktShelfProtEntry_LT.Reset();
        StocktShelfProtEntry_LT.SetRange("Document No.", StocktShelfProtEntry_PT."Document No.");
        if StocktShelfProtEntry_LT.Find('+') then
            LineNo_L := StocktShelfProtEntry_LT."Line No.";

        StocktShelfProtEntry_LT.Init();
        LineNo_L := LineNo_L + 1;
        StocktShelfProtEntry_LT."Document No." := StocktShelfProtEntry_PT."Document No.";
        StocktShelfProtEntry_LT."Line No." := LineNo_L;
        StocktShelfProtEntry_LT."Location Code" := StocktShelfProtEntry_PT."Location Code";
        StocktShelfProtEntry_LT."Counting Date" := StocktShelfProtEntry_PT."Counting Date";
        StocktShelfProtEntry_LT."Shelf/Bin No." := StocktShelfProtEntry_PT."Shelf/Bin No.";
        StocktShelfProtEntry_LT."User ID" := StocktShelfProtEntry_PT."User ID";
        StocktShelfProtEntry_LT.Quantity := Multiplicator_P;

        if CheckBarcode(Barcode_P, BarcodeType) and (BarcodeType <> BarcodeType::Default) then begin
            case BarcodeType of
                BarcodeType::"Single Ident":
                    StocktShelfProtEntry_LT."Serial No." := Barcode_P;
                BarcodeType::"Group Ident":
                    StocktShelfProtEntry_LT."Lot No." := Barcode_P;
                BarcodeType::GTIN:
                    StocktShelfProtEntry_LT."GTIN Code" := Barcode_P;
            end;
            StocktShelfProtEntry_LT."Ident Numbers Type Enum" := BarcodeType;
        end else
            StocktShelfProtEntry_LT."Unknown Barcode" := Barcode_P;

        StocktShelfProtEntry_LT.Insert();
    end;

    [Obsolete('Replaced by CheckBarcode procedure with Enum parameter to support extensibility', '27.0')]
    procedure CheckBarcode(Barcode_P: Code[18]; var BarcodeType_P: Option Default,"Single Ident","Group Ident",EAN): Boolean
    var
        BarcodeTypeEnum: Enum "BET FN Identification Nos Type";
    begin
#pragma warning disable AL0432
        case BarcodeType_P of
            BarcodeType_P::Default:
                BarcodeTypeEnum := BarcodeTypeEnum::Default;
            BarcodeType_P::"Single Ident":
                BarcodeTypeEnum := BarcodeTypeEnum::"Single Ident";
            BarcodeType_P::"Group Ident":
                BarcodeTypeEnum := BarcodeTypeEnum::"Group Ident";
            BarcodeType_P::EAN:
                BarcodeTypeEnum := BarcodeTypeEnum::GTIN;
        end;

        if CheckBarcode(Barcode_P, BarcodeTypeEnum) then begin
            case BarcodeTypeEnum of
                BarcodeTypeEnum::Default:
                    BarcodeType_P := BarcodeType_P::Default;
                BarcodeTypeEnum::"Single Ident":
                    BarcodeType_P := BarcodeType_P::"Single Ident";
                BarcodeTypeEnum::"Group Ident":
                    BarcodeType_P := BarcodeType_P::"Group Ident";
                BarcodeTypeEnum::GTIN:
                    BarcodeType_P := BarcodeType_P::EAN;
            end;
            exit(true);
        end;
        exit(false);
    end;

    procedure CheckBarcode(Barcode_P: Code[18]; var BarcodeType_P: Enum "BET FN Identification Nos Type"): Boolean
    var
        ItemReference: Record "Item Reference";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        LotNoInformation_LT: Record "Lot No. Information";
        SerialNoInformation_LT: Record "Serial No. Information";
        UnknownBarcodeErr: Label 'Unknown Barcode';
    begin
        if Barcode_P = '' then
            exit(false);

        ItemReference.Reset();
        ItemReference.BETFNSetGTINReferenceTypeFilter();
        ItemReference.SetRange("Reference No.", Barcode_P);

        if ItemReference.FindFirst() then begin
            BarcodeType_P := BarcodeType_P::GTIN;
            ItemVariant_LT.Get(ItemReference."Item No.", ItemReference."Variant Code");
            SetReturnValues(ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour", ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size", CopyStr(ItemVariant_LT.Description, 1, 30));
            exit(true);
        end;

        SerialNoInformation_LT.Reset();
        SerialNoInformation_LT.SetCurrentKey("Serial No.");
        SerialNoInformation_LT.SetRange("Serial No.", Barcode_P);

        LotNoInformation_LT.Reset();
        LotNoInformation_LT.SetCurrentKey("Lot No.");
        LotNoInformation_LT.SetRange("Lot No.", Barcode_P);

        if SerialNoInformation_LT.FindSet() and (SerialNoInformation_LT.Next() = 0) and LotNoInformation_LT.IsEmpty() then begin
            BarcodeType_P := BarcodeType_P::"Single Ident";
            ItemVariant_LT.Get(SerialNoInformation_LT."Item No.", SerialNoInformation_LT."Variant Code");
            SetReturnValues(ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour", ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size",
              CopyStr(SerialNoInformation_LT.Description, 1, 30));
            exit(true);
        end;

        if LotNoInformation_LT.FindSet() and (LotNoInformation_LT.Next() = 0) and SerialNoInformation_LT.IsEmpty() then begin
            BarcodeType_P := BarcodeType_P::"Group Ident";
            ItemVariant_LT.Get(LotNoInformation_LT."Item No.", LotNoInformation_LT."Variant Code");
            SetReturnValues(ItemVariant_LT."Item No.", ItemVariant_LT."BET FN Colour", ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size",
              CopyStr(LotNoInformation_LT.Description, 1, 30));
            exit(true);
        end;

        if Item_LT.Get(Barcode_P) and (Item_LT."BET FN Ident Nos Type Enum" = BarcodeType_P::Default) then begin
            BarcodeType_P := BarcodeType_P::Default;
            SetReturnValues(Item_LT."No.", '', '', '', CopyStr(Item_LT.Description, 1, 30));
            exit(true);
        end;

        SetReturnValues('', '', '', '', UnknownBarcodeErr);

        exit(false);
    end;

    procedure SetReturnValues(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; Description_P: Text[30])
    begin
        ItemNo_G := ItemNo_P;
        ColourCode_G := ColourCode_P;
        SizeRunCode_G := SizeRunCode_P;
        SizeCode_G := SizeCode_P;
        Description_G := Description_P;
    end;

    procedure GetReturnValues(var ItemNo_P: Code[20]; var ColourCode_P: Code[35]; var SizeRunCode_P: Code[10]; var SizeCode_P: Code[10]; var Description_P: Text[30])
    begin
        ItemNo_P := ItemNo_G;
        ColourCode_P := ColourCode_G;
        SizeRunCode_P := SizeRunCode_G;
        SizeCode_P := SizeCode_G;
        Description_P := Description_G;
    end;
}

