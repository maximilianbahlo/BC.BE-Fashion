/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
codeunit 5407654 "BET FN Posting Logistic Cor"
{
    Access = Public;
    Permissions = tabledata "BET FN BE Warehouse Setup" = r,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Logistic Correction Hdr" = rd,
                      tabledata "BET FN Logistic Correction Ln" = rd,
                      tabledata "BET FN Posted Logistic Cor Hdr" = ri,
                      tabledata "BET FN Posted Logistic Cor Ln" = ri,
                      tabledata "Item Journal Line" = r,
                      tabledata "Item" = r,
                      tabledata "User Setup" = r,
                      tabledata "Location" = r;

    procedure PostCorrectionDoc(var LogisticCorrectionHeader: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionLine: Record "BET FN Logistic Correction Ln";
        PostedLogCorrectionHeader_LT: Record "BET FN Posted Logistic Cor Hdr";
        ItemJournalLine: Record "Item Journal Line";
        UserSetup: Record "User Setup";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        PageManagement: Codeunit "Page Management";
        ItemJnlPostLine: Codeunit "Item Jnl.-Post Line";
        PostingNo_L: Code[20];
        PostingNoSeries_L: Code[20];
        ErrorInfo: ErrorInfo;
        MissingSetupLbl: Label 'Missing Setup';
        GoToFieldLbl: Label 'Go to Setup';
        NoPermissionToPostErr: Label 'User %1 has no permission to post correction documents.', Comment = '%1';
        NothingToPostErr: Label 'There is nothing to post.';
        PostingDateDifferentToWorkDateQst: Label 'Attention: Posting Date %1 is different to WorkDate() %2.\Continue?', Comment = '%1 %2';
        PostInventoryCorrectionDocumentQst: Label 'Would you like to post the inventory correction document %1?', Comment = '%1';
        PostLbl: Label 'Post:';
        IsHandled: Boolean;
    begin
        OnBeforeConfirm(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            if not ConfirmManagement.GetResponse(StrSubstNo(PostInventoryCorrectionDocumentQst, LogisticCorrectionHeader."No."), false) then
                Error('');

        Clear(DialogMgt);
        IsHandled := false;
        OnBeforeCallAdjustment(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            CallAdjustment(LogisticCorrectionHeader);

        if not UserSetup.Get(UserId()) or not UserSetup."BET FN Allowance Post Log Cor" then begin
            ErrorInfo.Title := MissingSetupLbl;
            ErrorInfo.Message := StrSubstNo(NoPermissionToPostErr, UserId());
            ErrorInfo.DetailedMessage := ErrorInfo.Callstack();
            ErrorInfo.DataClassification := ErrorInfo.DataClassification::CustomerContent;
            ErrorInfo.PageNo(PageManagement.GetPageID(UserSetup));
            ErrorInfo.FieldNo(UserSetup.FieldNo("BET FN Allowance Post Log Cor"));
            ErrorInfo.RecordId(UserSetup.RecordId());
            ErrorInfo.AddNavigationAction(GoToFieldLbl);
            Error(ErrorInfo);
        end;

        LogisticCorrectionHeader.TestField("Posting Date");
        LogisticCorrectionHeader.TestField("Gen. Bus. Posting Group");
        IsHandled := false;
        OnBeforeConfirm(LogisticCorrectionHeader, IsHandled);
        if not IsHandled then
            if LogisticCorrectionHeader."Posting Date" <> WorkDate() then
                if not ConfirmManagement.GetResponse(StrSubstNo(PostingDateDifferentToWorkDateQst, LogisticCorrectionHeader."Posting Date", WorkDate()), false) then
                    Error('');

        LogisticCorrectionLine.Reset();
        LogisticCorrectionLine.SetRange("Document No.", LogisticCorrectionHeader."No.");

        LogisticCorrectionLine.SetRange("Variant Code", '');
        if LogisticCorrectionLine.FindFirst() then
            LogisticCorrectionLine.TestField("Variant Code");
        LogisticCorrectionLine.SetRange("Variant Code");

        LogisticCorrectionLine.SetRange("Gen. Bus. Posting Group", '');
        if LogisticCorrectionLine.FindFirst() then
            LogisticCorrectionLine.TestField("Gen. Bus. Posting Group");
        LogisticCorrectionLine.SetRange("Gen. Bus. Posting Group");

        LogisticCorrectionLine.SetRange("Reason Code", '');
        if LogisticCorrectionLine.FindFirst() then
            LogisticCorrectionLine.TestField("Reason Code");
        LogisticCorrectionLine.SetRange("Reason Code");

        LogisticCorrectionLine.SetFilter(Quantity, '>%1', 0);
        if LogisticCorrectionLine.IsEmpty() then
            Error(NothingToPostErr);

        DialogMgt.OpenDialog(LogisticCorrectionLine.Count(), PostLbl);

        if LogisticCorrectionLine.FindSet(true) then begin
            GetPostingNo(LogisticCorrectionHeader, PostingNo_L, PostingNoSeries_L);
            CreatePostedDocument(LogisticCorrectionHeader, PostedLogCorrectionHeader_LT, PostingNo_L, PostingNoSeries_L);

            repeat
                case LogisticCorrectionLine."Entry Type" of
                    LogisticCorrectionLine."Entry Type"::"Positive Adjmt.",
                    LogisticCorrectionLine."Entry Type"::"Negative Adjmt.":
                        begin
                            LogisticCorrectionLine.TestField("Reason Code");
                            OnBeforeCreateItemJnlLine(LogisticCorrectionLine);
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
                ItemJnlPostLine.Run(ItemJournalLine);

                PostWarehouseJournalLine(ItemJournalLine);

                CreatePostedLines(PostedLogCorrectionHeader_LT, LogisticCorrectionLine);

                DialogMgt.UpdateDialog(0);
            until LogisticCorrectionLine.Next() = 0;
            DeleteUnpostedDocument(LogisticCorrectionHeader);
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
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
        BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InvPostingGroupCode: Code[20];
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        ItemJournalLine.Init();
        ItemJournalLine."Line No." := ItemJournalLine."Line No." + 1;
        case BETFNLogisticCorrectionLine."Entry Type" of
            BETFNLogisticCorrectionLine."Entry Type"::"Positive Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Positive Adjmt.");
            BETFNLogisticCorrectionLine."Entry Type"::"Negative Adjmt.":
                ItemJournalLine.Validate("Entry Type", ItemJournalLine."Entry Type"::"Negative Adjmt.");
            else
                BETFNLogisticCorrectionLine.FieldError("Entry Type");
        end;

        BETFNBEWarehouseSetup.Get();
#pragma warning disable AL0432
        if BETFNBEWarehouseSetup."Item Jnl. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("Item Jnl. Batch Name"));
        if BETFNBEWarehouseSetup."Item Jnl. Template Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("Item Jnl. Template Name"));
#pragma warning restore AL0432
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

        if ItemJournalLine."Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Location Code"), ItemJournalLine.RecordId());
        if ItemJournalLine."Gen. Bus. Posting Group" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Gen. Bus. Posting Group"), ItemJournalLine.RecordId());
        if ItemJournalLine."Reason Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJournalLine.FieldCaption("Reason Code"), ItemJournalLine.RecordId());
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

    local procedure PostWarehouseJournalLine(ItemJournalLine: Record "Item Journal Line")
    var
        Location: Record Location;
        TempWhseJnlLine: Record "Warehouse Journal Line" temporary;
        WhseJnlLine: Record "Warehouse Journal Line";
        TempTrackingSpecification: Record "Tracking Specification" temporary;
        WMSMgmt: Codeunit "WMS Management";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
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

        if not Location."Directed Put-away and Pick" then
            exit;

        ItemJournalLine.TestField("Bin Code");
        ItemJnlTemplateType := ItemJnlTemplateType::Item;
        ToTransfer := false;

        if not WMSMgmt.CreateWhseJnlLine(ItemJournalLine, ItemJnlTemplateType.AsInteger(), WhseJnlLine, ToTransfer) then
            exit;

        ItemTrackingMgt.SplitWhseJnlLine(WhseJnlLine, TempWhseJnlLine, TempTrackingSpecification, ToTransfer);
        if TempWhseJnlLine.FindSet() then
            repeat
                WMSMgmt.CheckWhseJnlLine(TempWhseJnlLine, 1, 0, ToTransfer);
                BETFNWhseGoodDataMgt.RegWhseJnlLineAfterPostItemJnlLine(ItemJournalLine, TempWhseJnlLine, IsHandled);
                if not IsHandled then
                    Error(WhseJnlLineNotRegisteredErr, ItemJournalLine."Line No.");
            until TempWhseJnlLine.Next() = 0;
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

