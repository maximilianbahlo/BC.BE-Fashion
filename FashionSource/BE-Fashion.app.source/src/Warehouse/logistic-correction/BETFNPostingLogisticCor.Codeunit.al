/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
codeunit 5407654 "BET FN Posting Logistic Cor"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Logistic Correction Hdr" = rdm,
        tabledata "BET FN Logistic Correction Ln" = rd,
        tabledata "BET FN Posted Logistic Cor Hdr" = i,
        tabledata "BET FN Posted Logistic Cor Ln" = i,
        tabledata "Location" = r,
        tabledata "User Setup" = r;

    var
        HideDialog: Boolean;

    procedure SetHideDialog(NewHideDialog: Boolean)
    begin
        HideDialog := NewHideDialog;
    end;

    procedure ConfirmPosting(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        PostingDateDifferentToWorkDateQst: Label 'Attention: Posting Date %1 is different to WorkDate() %2.\Continue?', Comment = '%1 %2';
        PostInventoryCorrectionDocumentQst: Label 'Would you like to post the inventory correction document %1?', Comment = '%1';
        MDECorrectionContextLbl: Label 'MDE correction for location %1', Comment = '%1 = Location code';
        DocumentContext: Text;
        IsHandled: Boolean;
    begin
        if HideDialog then
            exit(true);

        DocumentContext := LogisticCorrectionHeader."No.";
        if DocumentContext = '' then
            DocumentContext := StrSubstNo(MDECorrectionContextLbl, LogisticCorrectionHeader."Location Code");

        // confirm posting of the logistic correction document
        OnBeforeConfirm(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            if not ConfirmManagement.GetResponse(StrSubstNo(PostInventoryCorrectionDocumentQst, DocumentContext), false) then
                exit(false);

        // confirm different posting date to work date
        IsHandled := false;
        OnBeforeConfirm(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            if LogisticCorrectionHeader."Posting Date" <> WorkDate() then
                if not ConfirmManagement.GetResponse(StrSubstNo(PostingDateDifferentToWorkDateQst, LogisticCorrectionHeader."Posting Date", WorkDate()), false) then
                    exit(false);

        exit(true);
    end;

    procedure PostCorrectionDoc(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionLine: Record "BET FN Logistic Correction Ln";
        PostedLogCorrectionHeader_LT: Record "BET FN Posted Logistic Cor Hdr";
        ItemJournalLine: Record "Item Journal Line";
        UserSetup: Record "User Setup";
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        PageManagement: Codeunit "Page Management";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        PostingNo_L: Code[20];
        PostingNoSeries_L: Code[20];
        OriginalQuantity: Decimal;
        OriginalQuantityBase: Decimal;
        ErrorInfo: ErrorInfo;
        MissingSetupLbl: Label 'Missing Setup';
        GoToFieldLbl: Label 'Go to Setup';
        NoPermissionToPostErr: Label 'User %1 has no permission to post correction documents.', Comment = '%1';
        PostLbl: Label 'Post:';
        HidePostingDialogs: Boolean;
        IsHandled: Boolean;
    begin
        HidePostingDialogs := HideDialog or not GuiAllowed();

        LogisticCorrectionHeader.TestField(Status, LogisticCorrectionHeader.Status::Released);
        CheckBeforeRelease(LogisticCorrectionHeader);

        if not HidePostingDialogs then
            if not ConfirmPosting(LogisticCorrectionHeader) then
                Error('');

        Clear(DialogMgt);
        IsHandled := false;
        OnBeforeCallAdjustment(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            CallAdjustment(LogisticCorrectionHeader);

        if not UserSetup.Get(UserId()) or not UserSetup."BET FN Allowance Post Log Cor" then begin
            ErrorInfo.Title(MissingSetupLbl);
            ErrorInfo.Message(StrSubstNo(NoPermissionToPostErr, UserId()));
            ErrorInfo.DetailedMessage(ErrorInfo.Callstack());
            ErrorInfo.DataClassification(ErrorInfo.DataClassification::CustomerContent);
            ErrorInfo.PageNo(PageManagement.GetPageID(UserSetup));
            ErrorInfo.FieldNo(UserSetup.FieldNo("BET FN Allowance Post Log Cor"));
            ErrorInfo.RecordId(UserSetup.RecordId());
            ErrorInfo.AddNavigationAction(GoToFieldLbl);
            Error(ErrorInfo);
        end;

        LogisticCorrectionLine.Reset();
        LogisticCorrectionLine.SetRange("Document No.", LogisticCorrectionHeader."No.");

        if not HidePostingDialogs then
            DialogMgt.OpenDialog(LogisticCorrectionLine.Count(), PostLbl);

        if LogisticCorrectionLine.FindSet(true) then begin
            GetPostingNo(LogisticCorrectionHeader, PostingNo_L, PostingNoSeries_L);
            CreatePostedDocument(LogisticCorrectionHeader, PostedLogCorrectionHeader_LT, PostingNo_L, PostingNoSeries_L);

            repeat
                case LogisticCorrectionLine."Entry Type" of
                    LogisticCorrectionLine."Entry Type"::"Positive Adjmt.",
                    LogisticCorrectionLine."Entry Type"::"Negative Adjmt.":
                        begin
                            OnBeforeCreateItemJnlLine(LogisticCorrectionLine);
                            LogisticCorrectionLine.CheckItemTracking(true);
                            CreateItemJnlLine(
                                LogisticCorrectionHeader,
                                LogisticCorrectionLine,
                                ItemJournalLine,
                                LogisticCorrectionHeader.Description,
                                PostingNo_L,
                                PostingNoSeries_L
                            );
                        end;
                    else
                        LogisticCorrectionHeader.FieldError("Entry Type");
                end;

                Clear(ItemJnlPostLine);
                PrepareItemTracking(LogisticCorrectionLine, ItemJournalLine);
                OriginalQuantity := ItemJournalLine.Quantity;
                OriginalQuantityBase := ItemJournalLine."Quantity (Base)";
                if not ItemJnlPostLine.RunWithCheck(ItemJournalLine) then
                    ItemJnlPostLine.CheckItemTracking(ItemJournalLine);
                ItemJnlPostLine.CollectTrackingSpecification(TempTrackingSpecification);
                ItemJournalLine.Quantity := OriginalQuantity;
                ItemJournalLine."Quantity (Base)" := OriginalQuantityBase;

                PostWarehouseJournalLine(ItemJournalLine, TempTrackingSpecification);

                CreatePostedLines(PostedLogCorrectionHeader_LT, LogisticCorrectionLine);

                if not HidePostingDialogs then
                    DialogMgt.UpdateDialog(0);
            until LogisticCorrectionLine.Next() = 0;
            DeleteUnpostedDocument(LogisticCorrectionHeader);
            if not HidePostingDialogs then
                DialogMgt.CloseDialog();
        end;
    end;

    local procedure GetPostingNo(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; var PostingNo_P: Code[20]; var PostingNoSeries_P: Code[20])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        Clear(PostingNo_P);
        Clear(PostingNoSeries_P);

        FashionSetup_LT.Get();
        if FashionSetup_LT."Posted Logistic Corr. Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Posted Logistic Corr. Nos."));

        if FashionSetup_LT."Posted Logistic Corr. Nos." = LogisticCorrectionHeader_PT."No. Series" then begin
            PostingNoSeries_P := LogisticCorrectionHeader_PT."No. Series";
            PostingNo_P := LogisticCorrectionHeader_PT."No.";
        end else begin
            PostingNoSeries_P := FashionSetup_LT."Posted Logistic Corr. Nos.";
            PostingNo_P := NoSeries.GetNextNo(PostingNoSeries_P, LogisticCorrectionHeader_PT."Posting Date", true);
        end;
    end;

    local procedure CreateItemJnlLine(BETFNLogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; BETFNLogisticCorrectionLine: Record "BET FN Logistic Correction Ln"; var ItemJournalLine: Record "Item Journal Line"; Description: Text[50]; PostingNo: Code[20]; PostingNoSeries: Code[20])
    var
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
        BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
        InvPostingGroupCode: Code[20];
    begin
        Clear(ItemJournalLine);
        ItemJournalLine.Init();
        AssignItemJournalSource(ItemJournalLine);
        case BETFNLogisticCorrectionLine."Entry Type" of
            BETFNLogisticCorrectionLine."Entry Type"::"Positive Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
            BETFNLogisticCorrectionLine."Entry Type"::"Negative Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
            else
                BETFNLogisticCorrectionLine.FieldError("Entry Type");
        end;

        ItemJournalLine.Validate("Posting Date", BETFNLogisticCorrectionLine."Posting Date");
        ItemJournalLine."Document Date" := BETFNLogisticCorrectionHeader."Document Date";
        ItemJournalLine.Validate("Document No.", PostingNo);
        ItemJournalLine."Posting No. Series" := PostingNoSeries;
        ItemJournalLine.Validate("Item No.", BETFNLogisticCorrectionLine."Item No.");
        ItemJournalLine.Validate("Location Code", BETFNLogisticCorrectionLine."Location Code");
        ItemJournalLine.Validate("Variant Code", BETFNLogisticCorrectionLine."Variant Code");
        ItemJournalLine.Validate("Unit of Measure Code", BETFNLogisticCorrectionLine."Unit of Measure Code");
        OnBeforeValidateItemJnlLineQty(BETFNLogisticCorrectionLine, ItemJournalLine);

        ItemJournalLine.Validate(Quantity, BETFNLogisticCorrectionLine.Quantity);
        ItemJournalLine."Gen. Bus. Posting Group" := BETFNLogisticCorrectionLine."Gen. Bus. Posting Group";
        ItemJournalLine."Reason Code" := BETFNLogisticCorrectionLine."Reason Code";
        ItemJournalLine."Document Line No." := BETFNLogisticCorrectionLine."Line No.";
        ItemJournalLine.Description := Description;
        if BETFNLogisticCorrectionLine."Unit Cost (LCY)" > 0 then
            ItemJournalLine.Validate("Unit Cost", BETFNLogisticCorrectionLine."Unit Cost (LCY)");

        ItemJournalLine."Shortcut Dimension 1 Code" := BETFNLogisticCorrectionLine."Shortcut Dimension 1 Code";
        ItemJournalLine."Shortcut Dimension 2 Code" := BETFNLogisticCorrectionLine."Shortcut Dimension 2 Code";
        ItemJournalLine."Dimension Set ID" := BETFNLogisticCorrectionLine."Dimension Set ID";

        if BETFNLogisticCorrectionLine."Bin Code" <> '' then
            ItemJournalLine.Validate("Bin Code", BETFNLogisticCorrectionLine."Bin Code");

        #region [shadow-stock]
        if BETFNShadowStockMgt.IsShadowLocation(BETFNLogisticCorrectionLine."Location Code") then begin
            InvPostingGroupCode := BETFNLogisticCorrectionMgt.GetShadowInvBusPostingGrp(BETFNLogisticCorrectionLine."Entry Type", true);
            if ItemJournalLine."Inventory Posting Group" <> InvPostingGroupCode then
                ItemJournalLine."Inventory Posting Group" := InvPostingGroupCode;
        end;
        #endregion [shadow-stock]
    end;

    local procedure AssignItemJournalSource(var ItemJournalLine: Record "Item Journal Line")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        ExistingJournalLine: Record "Item Journal Line";
        ReservationEntry: Record "Reservation Entry";
        SourceLineNo: BigInteger;
        SourceExists: Boolean;
        SourceSequenceTok: Label 'BETFNLogCorItemJnlSource', Locked = true;
        SourceExhaustedErr: Label 'The journal tracking source for correction posting is exhausted. Contact the administrator before posting another correction.';
    begin
        if not NumberSequence.Exists(SourceSequenceTok, true) then begin
            FashionSetup.ReadIsolation(IsolationLevel::UpdLock);
            FashionSetup.Get();
            if not NumberSequence.Exists(SourceSequenceTok, true) then
                NumberSequence.Insert(SourceSequenceTok, 1, 1, true);
        end;
        ReservationEntry.SetRange("Source Type", Database::"Item Journal Line");
        ReservationEntry.SetRange("Source ID", ItemJournalLine."Journal Template Name");
        ReservationEntry.SetRange("Source Batch Name", ItemJournalLine."Journal Batch Name");
        repeat
            SourceLineNo := NumberSequence.Next(SourceSequenceTok, true);
            if (SourceLineNo < 1) or (SourceLineNo > 2147483647) then
                Error(SourceExhaustedErr);
            ItemJournalLine."Line No." := SourceLineNo;
            ReservationEntry.SetRange("Source Ref. No.", ItemJournalLine."Line No.");
            SourceExists := not ReservationEntry.IsEmpty();
            if not SourceExists then
                SourceExists := ExistingJournalLine.Get(ItemJournalLine."Journal Template Name", ItemJournalLine."Journal Batch Name", ItemJournalLine."Line No.");
        until not SourceExists;
    end;

    local procedure PrepareItemTracking(CorrectionLine: Record "BET FN Logistic Correction Ln"; var ItemJournalLine: Record "Item Journal Line")
    var
        IdentificationCard: Record "BET FN Identification Card";
        ItemLedgerEntry: Record "Item Ledger Entry";
        ReservationEntry: Record "Reservation Entry";
        ItemJournalReserve: Codeunit "Item Jnl. Line-Reserve";
        IdentityNo: Code[50];
        ExpectedBaseQuantity: Decimal;
        TrackingSourceErr: Label 'Correction %1, line %2 for item %3 could not register the exact tracking source. Check the identification card and tracking quantities before retrying.', Comment = '%1 = document no., %2 = line no., %3 = item no.';
    begin
        if (CorrectionLine."Serial No." = '') and (CorrectionLine."Lot No." = '') then
            exit;
        IdentityNo := CorrectionLine."Serial No.";
        if IdentityNo = '' then
            IdentityNo := CorrectionLine."Lot No.";
        IdentificationCard.ReadIsolation(IsolationLevel::UpdLock);
        if not IdentificationCard.Get(CopyStr(IdentityNo, 1, MaxStrLen(IdentificationCard."No."))) then
            Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        if (IdentificationCard."Item No." <> CorrectionLine."Item No.") or (IdentificationCard."Variant Code" <> CorrectionLine."Variant Code") then
            Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        if CorrectionLine."Serial No." <> '' then
            if IdentificationCard."Main Ident No." <> CorrectionLine."Lot No." then
                Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        ItemJournalLine."Serial No." := CorrectionLine."Serial No.";
        ItemJournalLine."Lot No." := CorrectionLine."Lot No.";
        ItemLedgerEntry.SetRange("Item No.", CorrectionLine."Item No.");
        ItemLedgerEntry.SetRange("Variant Code", CorrectionLine."Variant Code");
        ItemLedgerEntry.SetRange("Serial No.", CorrectionLine."Serial No.");
        ItemLedgerEntry.SetRange("Lot No.", CorrectionLine."Lot No.");
        if ItemLedgerEntry.FindLast() then begin
            ItemJournalLine."Expiration Date" := ItemLedgerEntry."Expiration Date";
            ItemJournalLine."Warranty Date" := ItemLedgerEntry."Warranty Date";
        end;
        ItemJournalReserve.CreateItemTracking(ItemJournalLine);
        ItemJournalLine.SetReservEntrySourceFilters(ReservationEntry, true);
        ExpectedBaseQuantity := ItemJournalLine."Quantity (Base)";
        if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::"Negative Adjmt." then
            ExpectedBaseQuantity := -ExpectedBaseQuantity;
        if not ReservationEntry.FindSet() then
            Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        repeat
            if (ReservationEntry."Item No." <> CorrectionLine."Item No.") or
               (ReservationEntry."Variant Code" <> CorrectionLine."Variant Code") or
               (ReservationEntry."Location Code" <> CorrectionLine."Location Code") or
               (ReservationEntry."Serial No." <> CorrectionLine."Serial No.") or
               (ReservationEntry."Lot No." <> CorrectionLine."Lot No.")
            then
                Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        until ReservationEntry.Next() = 0;
        ReservationEntry.CalcSums("Quantity (Base)", "Qty. to Handle (Base)", "Qty. to Invoice (Base)");
        if (ReservationEntry."Quantity (Base)" <> ExpectedBaseQuantity) or
           (ReservationEntry."Qty. to Handle (Base)" <> ExpectedBaseQuantity) or
           (ReservationEntry."Qty. to Invoice (Base)" <> ExpectedBaseQuantity)
        then
            Error(TrackingSourceErr, CorrectionLine."Document No.", CorrectionLine."Line No.", CorrectionLine."Item No.");
        ItemJournalLine.ClearTracking();
        ItemJournalLine.ClearDates();
    end;

    local procedure CallAdjustment(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        TempItem_LTT: Record Item temporary;
        AdjustCostItemEntries_LR: Report "Adjust Cost - Item Entries";
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        OnBeforeFindSetLogisticCorrectionLine_CallAdjustment(LogisticCorrectionLine_LT);
        if LogisticCorrectionLine_LT.FindSet() then
            repeat
                if not TempItem_LTT.Get(LogisticCorrectionLine_LT."Item No.") then begin
                    TempItem_LTT.Init();
                    TempItem_LTT."No." := LogisticCorrectionLine_LT."Item No.";
                    TempItem_LTT.Insert();

                    Clear(AdjustCostItemEntries_LR);
                    AdjustCostItemEntries_LR.InitializeRequest(TempItem_LTT."No.", '');
                    AdjustCostItemEntries_LR.UseRequestPage(false);
                    AdjustCostItemEntries_LR.RunModal();

                end;
            until LogisticCorrectionLine_LT.Next() = 0;

    end;

    local procedure CreatePostedDocument(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; var PostedLogCorrectionHeader_PT: Record "BET FN Posted Logistic Cor Hdr"; PostingNo_P: Code[20]; PostingNoSeries_P: Code[20])
    begin
        PostedLogCorrectionHeader_PT.Init();
        PostedLogCorrectionHeader_PT.TransferFields(LogisticCorrectionHeader_PT);
        PostedLogCorrectionHeader_PT."No." := PostingNo_P;
        PostedLogCorrectionHeader_PT."No. Series" := PostingNoSeries_P;
        PostedLogCorrectionHeader_PT."Source Document No." := LogisticCorrectionHeader_PT."No.";
        PostedLogCorrectionHeader_PT."Source No. Series" := LogisticCorrectionHeader_PT."No. Series";
        PostedLogCorrectionHeader_PT.Insert(true);
    end;

    local procedure CreatePostedLines(PostedLogCorrectionHeader_PT: Record "BET FN Posted Logistic Cor Hdr"; BETFNLogisticCorrectionLine: Record "BET FN Logistic Correction Ln")
    var
        PostedLogCorrectionLine_LT: Record "BET FN Posted Logistic Cor Ln";
    begin
        PostedLogCorrectionLine_LT.Init();
        PostedLogCorrectionLine_LT.TransferFields(BETFNLogisticCorrectionLine);
        PostedLogCorrectionLine_LT."Document No." := PostedLogCorrectionHeader_PT."No.";
        PostedLogCorrectionLine_LT."Line No." := BETFNLogisticCorrectionLine."Line No.";

        PostedLogCorrectionLine_LT."Source Document No." := BETFNLogisticCorrectionLine."Document No.";
        PostedLogCorrectionLine_LT."Source Document Line No." := BETFNLogisticCorrectionLine."Line No.";
        PostedLogCorrectionLine_LT.Insert();
    end;

    local procedure DeleteUnpostedDocument(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionHeader_LT: Record "BET FN Logistic Correction Hdr";
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
    begin
        LogisticCorrectionHeader_LT.Reset();
        LogisticCorrectionHeader_LT.Get(LogisticCorrectionHeader_PT."No.");
        if LogisticCorrectionHeader_LT.HasLinks() then
            LogisticCorrectionHeader_LT.DeleteLinks();
        LogisticCorrectionHeader_LT.Delete();

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
        if not LogisticCorrectionLine_LT.IsEmpty() then
            LogisticCorrectionLine_LT.DeleteAll();
    end;

    local procedure PostWarehouseJournalLine(ItemJournalLine: Record "Item Journal Line"; var TempTrackingSpecification: Record "Tracking Specification" temporary)
    var
        Location: Record Location;
        TempWhseJnlLine: Record "Warehouse Journal Line" temporary;
        WhseJnlLine: Record "Warehouse Journal Line";
        WMSMgmt: Codeunit "WMS Management";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        WhseJnlRegisterLine: Codeunit "Whse. Jnl.-Register Line";
        BETFNWhseGoodDataMgt: Codeunit "BET FN Whse Good Data Mgt";
        ItemJnlTemplateType: Enum "Item Journal Template Type";
        ToTransfer: Boolean;
        IsHandled: Boolean;
        WhseJnlLineNotRegisteredErr: Label 'Warehouse Journal Line not registered after posting Item Journal Line %1', Comment = '%1';
    begin
        if not Location.Get(ItemJournalLine."Location Code") then
            exit;

        if not Location."Bin Mandatory" then
            exit;

        ItemJnlTemplateType := ItemJnlTemplateType::Item;
        ToTransfer := false;

        if not WMSMgmt.CreateWhseJnlLine(ItemJournalLine, ItemJnlTemplateType.AsInteger(), WhseJnlLine, ToTransfer) then
            exit;

        ItemTrackingMgt.SplitWhseJnlLine(WhseJnlLine, TempWhseJnlLine, TempTrackingSpecification, ToTransfer);
        if TempWhseJnlLine.FindSet() then
            repeat
                WMSMgmt.CheckWhseJnlLine(TempWhseJnlLine, 1, 0, ToTransfer);
                IsHandled := false;
                if Location."Directed Put-away and Pick" then begin
                    BETFNWhseGoodDataMgt.RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine, TempWhseJnlLine, IsHandled);
                    if not IsHandled then
                        Error(WhseJnlLineNotRegisteredErr, ItemJournalLine."Line No.");
                end else
                    WhseJnlRegisterLine.Run(TempWhseJnlLine);
            until TempWhseJnlLine.Next() = 0;
    end;

    procedure SetStatus(var BETFNLogisticCorrectionHdr: Record "BET FN Logistic Correction Hdr"; StatusParam: Option Open,Released)
    begin
        if StatusParam = StatusParam::Released then
            CheckBeforeRelease(BETFNLogisticCorrectionHdr);

        BETFNLogisticCorrectionHdr.Validate(Status, StatusParam);
        BETFNLogisticCorrectionHdr.Modify();
    end;

    local procedure CheckBeforeRelease(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    var
        Item: Record Item;
        LogisticCorrectionLine: Record "BET FN Logistic Correction Ln";
        Location: Record Location;
        NothingToReleaseErr: Label 'There is nothing to release.';
        TrackingContextErr: Label 'Correction %1, line %2 has tracking assigned to a different location or correction direction. Recreate the assignment before posting.', Comment = '%1 = correction, %2 = line';
    begin
        LogisticCorrectionHeader.TestField("Posting Date");
        LogisticCorrectionHeader.TestField("Gen. Bus. Posting Group");

        LogisticCorrectionLine.Reset();
        LogisticCorrectionLine.SetRange("Document No.", LogisticCorrectionHeader."No.");
        LogisticCorrectionLine.SetFilter(Quantity, '>%1', 0);
        if LogisticCorrectionLine.IsEmpty() then
            Error(NothingToReleaseErr);

        LogisticCorrectionLine.SetRange(Quantity);

        if LogisticCorrectionLine.FindSet() then
            repeat
                LogisticCorrectionLine.CheckItemTracking(true);
                if (LogisticCorrectionLine."Serial No." <> '') or (LogisticCorrectionLine."Lot No." <> '') then
                    if (LogisticCorrectionLine."Location Code" <> LogisticCorrectionHeader."Location Code") or
                       (LogisticCorrectionLine."Entry Type" <> LogisticCorrectionHeader."Entry Type")
                    then
                        Error(TrackingContextErr, LogisticCorrectionHeader."No.", LogisticCorrectionLine."Line No.");
                LogisticCorrectionLine.TestField("Item No.");
                LogisticCorrectionLine.TestField("Location Code");
                Item.Get(LogisticCorrectionLine."Item No.");
                if Item."BET FN Ident Nos Type Enum" <> Item."BET FN Ident Nos Type Enum"::Default then
                    LogisticCorrectionLine.TestField("Variant Code");
                LogisticCorrectionLine.TestField("Unit of Measure Code");
                LogisticCorrectionLine.TestField("Quantity");
                LogisticCorrectionLine.TestField("Gen. Bus. Posting Group");
                LogisticCorrectionLine.TestField("Reason Code");

                if Location.Get(LogisticCorrectionLine."Location Code") then
                    if Location."Bin Mandatory" then
                        LogisticCorrectionLine.TestField("Bin Code");

            until LogisticCorrectionLine.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemJnlLine(var LogisticCorrectionLine: Record "BET FN Logistic Correction Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeValidateItemJnlLineQty(BETFNLogisticCorrectionLine: Record "BET FN Logistic Correction Ln"; var ItemJournalLine: Record "Item Journal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindSetLogisticCorrectionLine_CallAdjustment(var LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeConfirm(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallAdjustment(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr"; var IsHandled: Boolean)
    begin
    end;
}

