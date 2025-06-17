/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
codeunit 5407653 "BET FN Logistic Correction Mgt"
{
    Access = Public;
    procedure InsertEANFromBarcodeToLogisticCorrDocumentline(var Barcode_P: Code[20]; IsCancel_P: Boolean; LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        EAN_LT: Record "BET FN EAN";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        NextLineNo_L: Integer;
        CancellationNotPossibleErr: Label 'Cancellation not possible.';
        IsHandled: Boolean;
    begin
        OnBeforeInsertEANFromBarcodeToLogisticCorrDocumentline(Barcode_P, IsCancel_P, LogisticCorrectionHeader_PT, EAN_LT, IsHandled);
        if not IsHandled then
            EAN_LT.Get(Barcode_P);

        LogisticCorrectionHeader_PT.TestField("Location Code");
        LogisticCorrectionHeader_PT.TestField("Posting Date");
        LogisticCorrectionHeader_PT.TestField("Gen. Bus. Posting Group");

        case LogisticCorrectionHeader_PT."Entry Type" of
            LogisticCorrectionHeader_PT."Entry Type"::"Negative Adjmt.":
                LogisticCorrectionHeader_PT.TestField("Reason Code");
        end;

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        LogisticCorrectionLine_LT.SetRange("Item No.", EAN_LT."Item No.");
        LogisticCorrectionLine_LT.SetRange("Variant Code", EAN_LT."Variant Code");
        LogisticCorrectionLine_LT.SetRange("Posting Date", LogisticCorrectionHeader_PT."Posting Date");
        LogisticCorrectionLine_LT.SetRange("Entry Type", LogisticCorrectionHeader_PT."Entry Type");
        LogisticCorrectionLine_LT.SetRange("Location Code", LogisticCorrectionHeader_PT."Location Code");
        LogisticCorrectionLine_LT.SetRange("Reason Code", LogisticCorrectionHeader_PT."Reason Code");
        LogisticCorrectionLine_LT.SetRange("Gen. Bus. Posting Group", LogisticCorrectionHeader_PT."Gen. Bus. Posting Group");

        LogisticCorrectionLine_LT.ReadIsolation := LogisticCorrectionLine_LT.ReadIsolation::UpdLock;

        if LogisticCorrectionLine_LT.FindFirst() then begin
            if not IsCancel_P then
                LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity + 1)
            else
                if LogisticCorrectionLine_LT.Quantity > 0 then
                    LogisticCorrectionLine_LT.Validate(Quantity, LogisticCorrectionLine_LT.Quantity - 1)
                else
                    Error(CancellationNotPossibleErr);
            LogisticCorrectionLine_LT.Modify();

            if LogisticCorrectionLine_LT.Quantity = 0 then
                LogisticCorrectionLine_LT.Delete(true);
        end else begin
            if IsCancel_P then
                Error(CancellationNotPossibleErr);

            LogisticCorrectionLine_LT.Reset();
            LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
            LogisticCorrectionLine_LT.ReadIsolation := LogisticCorrectionLine_LT.ReadIsolation::UpdLock;

            if LogisticCorrectionLine_LT.FindLast() then
                NextLineNo_L := LogisticCorrectionLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            LogisticCorrectionLine_LT.Init();
            LogisticCorrectionLine_LT."Document No." := LogisticCorrectionHeader_PT."No.";
            LogisticCorrectionLine_LT."Line No." := NextLineNo_L;
            LogisticCorrectionLine_LT.Insert(true);

            LogisticCorrectionLine_LT.Validate("Item No.", EAN_LT."Item No.");
            LogisticCorrectionLine_LT.Validate("Variant Code", EAN_LT."Variant Code");
            LogisticCorrectionLine_LT.Validate(Quantity, 1);
            LogisticCorrectionLine_LT.Modify();
        end;

        Barcode_P := '';
    end;

    procedure GetLastScanInfo(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; EAN_P: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour_P: Code[35]; var LastScanColourText_P: Text[50]; var LastEAN_P: Code[20]; var QtyScannedLastSKU_P: Decimal; var QtyTotalScanned_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        EAN_LT: Record "BET FN EAN";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        IsHandled: Boolean;
    begin
        OnGetLastScanInfo(LogisticCorrectionHeader_PT, EAN_P, LastScanItemNo_P, LastScanItemDescription_P, LastScanSize_P, LastScanColour_P, LastScanColourText_P, LastEAN_P, QtyScannedLastSKU_P, QtyTotalScanned_P, EAN_LT, IsHandled);
        if not IsHandled then
            EAN_LT.Get(EAN_P);

        LastScanItemNo_P := EAN_LT."Item No.";
        LastScanItemDescription_P := CopyStr(EAN_LT.Description, 1, MaxStrLen(LastScanItemDescription_P));
        LastScanSize_P := EAN_LT.Size;
        LastScanColour_P := EAN_LT."Colour Code";
        LastEAN_P := EAN_LT.Code;
        ColoursAssigned_LT.Get(EAN_LT."Item No.", EAN_LT."Colour Code");
        LastScanColourText_P := ColoursAssigned_LT."Colour Description";

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        LogisticCorrectionLine_LT.SetRange("EAN-Code", EAN_LT.Code);
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyScannedLastSKU_P := LogisticCorrectionLine_LT.Quantity;

        LogisticCorrectionLine_LT.SetRange("EAN-Code");
        LogisticCorrectionLine_LT.CalcSums(Quantity);
        QtyTotalScanned_P := LogisticCorrectionLine_LT.Quantity;
    end;

    [Obsolete('replaced by BETFNLogisticCorrection.Report', '26.2')]
    procedure GetCompletlyInventory(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; Confirm_P: Boolean)
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        Item_LT: Record Item;
        ConfirmManagement: Codeunit "Confirm Management";
        InventoryPerLocation_LQ: Query "BET FN Inventory Per Location";
        Window_L: Dialog;
        NextLineNo_L: Integer;
        CalculateInventoryTxt: Label 'Calculate Inventory';
        CancelledByUserErr: Label 'Cancelled by User.';
        FinishedTxt: Label 'Finished.';
        LinesAlreadyExistErr: Label 'There are already lines existing.';
        AddToLogisticCorrectionQst: Label 'Do you want to add the complete inventory of Location %1 to the inventory correction? Continue.', Comment = '%1';

        IsHandled: Boolean;
    begin
        LogisticCorrectionHeader_PT.TestField("Location Code");
        LogisticCorrectionHeader_PT.TestField("Gen. Bus. Posting Group");
        if LogisticCorrectionHeader_PT."Entry Type" = LogisticCorrectionHeader_PT."Entry Type"::"Negative Adjmt." then
            LogisticCorrectionHeader_PT.TestField("Reason Code");

        LogisticCorrectionHeader_PT.TestField("Posting Date");

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        if not LogisticCorrectionLine_LT.IsEmpty() then
            Error(LinesAlreadyExistErr);

        if Confirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(AddToLogisticCorrectionQst, LogisticCorrectionHeader_PT."Location Code"), true) then
                Error(CancelledByUserErr);

        OnBeforeOpenInventoryPerLocationQuery(LogisticCorrectionHeader_PT, LogisticCorrectionLine_LT, Confirm_P, IsHandled);
        if not IsHandled then begin
            // statt:
            // InventoryPerLocation_LQ.SetRange(Location_Filter,LogisticCorrectionHeader_PT."Location Code");
            InventoryPerLocation_LQ.SetRange(LocationCode, LogisticCorrectionHeader_PT."Location Code");
            InventoryPerLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
            InventoryPerLocation_LQ.Open();
            NextLineNo_L := 10000;

            if GuiAllowed() then
                Window_L.Open(CalculateInventoryTxt);

            while InventoryPerLocation_LQ.Read() do begin
                if InventoryPerLocation_LQ.InventoryQty_Sum <> 0 then begin
                    LogisticCorrectionLine_LT.Init();
                    LogisticCorrectionLine_LT."Document No." := LogisticCorrectionHeader_PT."No.";
                    LogisticCorrectionLine_LT."Line No." := NextLineNo_L;
                    LogisticCorrectionLine_LT.Validate("Item No.", InventoryPerLocation_LQ.ItemNo);
                    LogisticCorrectionLine_LT.Validate("Variant Code", InventoryPerLocation_LQ.VariantCode);
                    LogisticCorrectionLine_LT.Validate(Quantity, InventoryPerLocation_LQ.InventoryQty_Sum);
                    LogisticCorrectionLine_LT.Insert(true);
                end;

                NextLineNo_L += 10000;
            end;


            if GuiAllowed() then
                Window_L.Close();

            if Confirm_P then
                Message(FinishedTxt);
        end;
    end;

    #region [pmde]

    procedure CreateLogisticCorrectionHeader(var LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; LocationCode_P: Code[10]; EntryType_P: Option "Positive Adjmt.","Negative Adjmt."; PostingDate_P: Date; ReasonCode_P: Code[10]; GenBusPostingGroup_P: Code[20]; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20])
    begin
        LogisticCorrectionHeader_PT.Reset();
        Clear(LogisticCorrectionHeader_PT);
        LogisticCorrectionHeader_PT.Init();
        LogisticCorrectionHeader_PT."No." := '';
        LogisticCorrectionHeader_PT.Insert(true);

        LogisticCorrectionHeader_PT."Location Code" := LocationCode_P;
        LogisticCorrectionHeader_PT."Entry Type" := EntryType_P;
        if PostingDate_P <> 0D then
            LogisticCorrectionHeader_PT."Posting Date" := PostingDate_P;
        if ReasonCode_P <> '' then
            LogisticCorrectionHeader_PT."Reason Code" := ReasonCode_P;
        if GenBusPostingGroup_P <> '' then
            LogisticCorrectionHeader_PT."Gen. Bus. Posting Group" := GenBusPostingGroup_P;

        LogisticCorrectionHeader_PT."Source Type" := SourceType_P;
        LogisticCorrectionHeader_PT."Source Subtype" := SourceSubtype_P;
        LogisticCorrectionHeader_PT."Source No." := SourceNo_P;
        LogisticCorrectionHeader_PT.Modify();
    end;

    procedure CreateLogisticCorrectionLine(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; var LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"; var NextLineNo_P: Integer; LocationCode_P: Code[10]; BinCode_P: Code[20]; EntryType_P: Option "Positive Adjmt.","Negative Adjmt."; ReasonCode_P: Code[10]; GenBusPostingGroup_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Quantity_P: Decimal; SourceType_P: Integer; SourceSubtype_P: Integer; SourceNo_P: Code[20]; SourceLineNo_P: Integer)
    begin
        LogisticCorrectionLine_PT.Reset();
        Clear(LogisticCorrectionLine_PT);
        LogisticCorrectionLine_PT.Init();
        LogisticCorrectionLine_PT."Document No." := LogisticCorrectionHeader_PT."No.";
        NextLineNo_P += 10000;
        LogisticCorrectionLine_PT."Line No." := NextLineNo_P;
        LogisticCorrectionLine_PT.Insert(true);

        if LocationCode_P <> '' then
            LogisticCorrectionLine_PT.Validate("Location Code", LocationCode_P);
        if BinCode_P <> '' then
            LogisticCorrectionLine_PT.Validate("Bin Code", BinCode_P);

        LogisticCorrectionLine_PT."Entry Type" := EntryType_P;
        if ReasonCode_P <> '' then
            LogisticCorrectionLine_PT."Reason Code" := ReasonCode_P;
        if GenBusPostingGroup_P <> '' then
            LogisticCorrectionLine_PT."Gen. Bus. Posting Group" := GenBusPostingGroup_P;

        LogisticCorrectionLine_PT.Validate("Item No.", ItemNo_P);
        LogisticCorrectionLine_PT.Validate("Variant Code", VariantCode_P);
        LogisticCorrectionLine_PT.Validate(Quantity, Quantity_P);

        LogisticCorrectionLine_PT."Source Type" := SourceType_P;
        LogisticCorrectionLine_PT."Source Subtype" := SourceSubtype_P;
        LogisticCorrectionLine_PT."Source No." := SourceNo_P;
        LogisticCorrectionLine_PT."Source Line No." := SourceLineNo_P;
        LogisticCorrectionLine_PT.Modify();
    end;

    #endregion [pmde]

    #region [shadow-stock]
    procedure AssignShadowStockPostingGroups(var BETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
    begin
        if BETFNShadowStockMgt.IsShadowLocation(BETFNLogisticCorrectionHdr."Location Code") then
            BETFNLogisticCorrectionHdr.Validate("Gen. Bus. Posting Group", GetShadowGenBusPostingGrp(BETFNLogisticCorrectionHdr."Entry Type", true))
        else begin
            BETFNFashionSetup.Get();
            BETFNLogisticCorrectionHdr.Validate("Gen. Bus. Posting Group", BETFNFashionSetup."Logistic Corr. PostingGroup");
        end;
    end;

    procedure CheckChangeAllowedInLines(var BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln"; xBETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln"; FieldNo: Integer): Boolean
    var
        BETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
        LocationNotAllowedErr: Label 'Mix of Shadow and Normal Locations is not allowed in %1 %2.', Comment = 'DEU=Mischung aus Schattenlager und normales Lager nicht erlaubt in %1 %2.;ENU=Mix of Shadow and Normal Locations not allowed in %1 %2.';
        ValueNotAllowedErr: Label 'The value of field "%1" of record "%2" is "%3" but should be "%4".', Comment = '%1 = FieldCaption; %2 = RecordId; %3 = FieldValue; %4 = FieldValue';
        IsHandled: Boolean;
    begin
        BETFNLogisticCorrectionHdr.Get(BETFNLogisticCorrectionLn."Document No.");
        if BETFNShadowStockMgt.IsShadowLocation(BETFNLogisticCorrectionLn."Location Code") <> BETFNShadowStockMgt.IsShadowLocation(BETFNLogisticCorrectionHdr."Location Code") then
            Error(LocationNotAllowedErr, BETFNLogisticCorrectionHdr.TableCaption(), BETFNLogisticCorrectionLn."Document No.");

        OnBeforeCheckNewValueInLines(BETFNLogisticCorrectionLn, xBETFNLogisticCorrectionLn, FieldNo, IsHandled);
        if IsHandled then
            exit;
        case FieldNo of
            BETFNLogisticCorrectionLn.FieldNo("Location Code"):
                if BETFNLogisticCorrectionLn."Location Code" <> BETFNLogisticCorrectionHdr."Location Code" then
                    Error(ValueNotAllowedErr, BETFNLogisticCorrectionLn.FieldCaption("Location Code"), BETFNLogisticCorrectionLn.RecordId(), BETFNLogisticCorrectionLn."Location Code", BETFNLogisticCorrectionHdr."Location Code");
            BETFNLogisticCorrectionLn.FieldNo("Entry Type"):
                if BETFNLogisticCorrectionLn."Entry Type" <> BETFNLogisticCorrectionHdr."Entry Type" then
                    Error(ValueNotAllowedErr, BETFNLogisticCorrectionLn.FieldCaption("Entry Type"), BETFNLogisticCorrectionLn.RecordId(), BETFNLogisticCorrectionLn."Entry Type", BETFNLogisticCorrectionHdr."Entry Type");
            BETFNLogisticCorrectionLn.FieldNo("Gen. Bus. Posting Group"):
                if BETFNLogisticCorrectionLn."Gen. Bus. Posting Group" <> BETFNLogisticCorrectionHdr."Gen. Bus. Posting Group" then
                    Error(ValueNotAllowedErr, BETFNLogisticCorrectionLn.FieldCaption("Gen. Bus. Posting Group"), BETFNLogisticCorrectionLn.RecordId(), BETFNLogisticCorrectionLn."Gen. Bus. Posting Group", BETFNLogisticCorrectionHdr."Gen. Bus. Posting Group");
        end;
    end;

    procedure GetShadowGenBusPostingGrp(Type: Option PositiveAdjmt,NegativeAdjmt; WithTestfield: Boolean): Code[20]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        BETFNFashionSetup.Get();
        case Type of
            Type::PositiveAdjmt:
                begin
                    if WithTestfield then
                        if BETFNFashionSetup."Pos.Adj.Shadow Posting Group" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());
                    exit(BETFNFashionSetup."Pos.Adj.Shadow Posting Group");
                end;
            Type::NegativeAdjmt:
                begin
                    if WithTestfield then
                        if BETFNFashionSetup."Neg.Adj.Shadow Posting Group" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Posting Group"), BETFNFashionSetup.TableCaption());
                    exit(BETFNFashionSetup."Neg.Adj.Shadow Posting Group");
                end;
        end;
        exit('');
    end;

    procedure GetShadowInvBusPostingGrp(Type: Option PositiveAdjmt,NegativeAdjmt; WithTestfield: Boolean): Code[20]
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ValueMustNotBeEmptyFashionSetupErr: Label 'The value of the field "%1" in "%2" must not be empty.', Comment = '%1 = Fieldcaption, %2 = TableCaption';
    begin
        BETFNFashionSetup.Get();
        case Type of
            Type::PositiveAdjmt:
                begin
                    if WithTestfield then
                        if BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Pos.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
                    exit(BETFNFashionSetup."Pos.Adj.Shadow Inv.PostingGrp");
                end;
            Type::NegativeAdjmt:
                begin
                    if WithTestfield then
                        if BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp" = '' then
                            Error(ValueMustNotBeEmptyFashionSetupErr, BETFNFashionSetup.FieldCaption("Neg.Adj.Shadow Inv.PostingGrp"), BETFNFashionSetup.TableCaption());
                    exit(BETFNFashionSetup."Neg.Adj.Shadow Inv.PostingGrp");
                end;
        end;
        exit('');
    end;
    #endregion [shadow-stock]

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEANFromBarcodeToLogisticCorrDocumentline(var Barcode: Code[20]; IsCancel: Boolean; LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; var EAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetLastScanInfo(LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; EAN: Code[20]; var LastScanItemNo_P: Code[20]; var LastScanItemDescription_P: Text[50]; var LastScanSize_P: Code[10]; var LastScanColour: Code[35]; var LastScanColourText: Text[50]; var LastEAN: Code[20]; var QtyScannedLastSKU: Decimal; var QtyTotalScanned: Decimal; var BETFNEAN: Record "BET FN EAN"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOpenInventoryPerLocationQuery(LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; var LogisticCorrectionLine: Record "BET FN Logistic Correction Ln"; Confirm: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckNewValueInLines(var BETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln"; xBETFNLogisticCorrectionLn: Record "BET FN Logistic Correction Ln"; FieldNo: Integer; var IsHandled: Boolean)
    begin
    end;
    #endregion
}

