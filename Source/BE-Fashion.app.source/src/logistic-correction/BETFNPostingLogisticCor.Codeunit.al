/// <summary>
/// [logistic-correction]
/// Modules: 
/// </summary>
codeunit 5407654 "BET FN Posting Logistic Cor"
{
    procedure PostCorrectionDoc(var LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        PostedLogCorrectionHeader_LT: Record "BET FN Posted Logistic Cor Hdr";
        ItemJournalLine_LT: Record "Item Journal Line";
        UserSetup_LT: Record "User Setup";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ItemJnlPostBatch: Codeunit "Item Jnl.-Post Batch";
        PostingNo_L: Code[20];
        PostingNoSeries_L: Code[20];
        CancelledByUserErr: Label 'Cancelled by user.';
        NoPermissionToPostErr: Label 'User %1 has no permission to post correction documents.', Comment = '%1';
        NothingToPostErr: Label 'There is nothing to post.';
        PostingDateDifferentToWorkDateQst: Label 'Attention: Posting Date %1 is different to WorkDate() %2.\Continue?', Comment = '%1 %2';
        PostInventoryCorrectionDocumentQst: Label 'Would you like to post the inventory correction document %1?', Comment = '%1';
        PostLbl: Label 'Post:';
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(PostInventoryCorrectionDocumentQst, LogisticCorrectionHeader_PT."No."), false) then
            Error(CancelledByUserErr);

        Clear(DialogMgt_LC);
        CallAdjustment(LogisticCorrectionHeader_PT);

        UserSetup_LT.Get(UserId());
        if not UserSetup_LT."BET FN Allowance Post Log Cor" then
            Error(NoPermissionToPostErr, UserSetup_LT."User ID");

        LogisticCorrectionHeader_PT.TestField("Posting Date");
        LogisticCorrectionHeader_PT.TestField("Gen. Bus. Posting Group");
        if LogisticCorrectionHeader_PT."Posting Date" <> WorkDate() then
            if not ConfirmManagement.GetResponse(StrSubstNo(PostingDateDifferentToWorkDateQst, LogisticCorrectionHeader_PT."Posting Date", WorkDate()), false) then
                Error(CancelledByUserErr);

        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");

        LogisticCorrectionLine_LT.SetRange("Variant Code", '');
        if LogisticCorrectionLine_LT.FindFirst() then
            LogisticCorrectionLine_LT.TestField("Variant Code");
        LogisticCorrectionLine_LT.SetRange("Variant Code");

        //beterna MTH 15.08.18...
        LogisticCorrectionLine_LT.SetRange("Gen. Bus. Posting Group", '');
        if LogisticCorrectionLine_LT.FindFirst() then
            LogisticCorrectionLine_LT.TestField("Gen. Bus. Posting Group");
        LogisticCorrectionLine_LT.SetRange("Gen. Bus. Posting Group");

        LogisticCorrectionLine_LT.SetRange("Reason Code", '');
        if LogisticCorrectionLine_LT.FindFirst() then
            LogisticCorrectionLine_LT.TestField("Reason Code");
        LogisticCorrectionLine_LT.SetRange("Reason Code");
        //...beterna MTH 15.08.18

        LogisticCorrectionLine_LT.SetFilter(Quantity, '>%1', 0);
        if LogisticCorrectionLine_LT.IsEmpty() then
            Error(NothingToPostErr);

        DialogMgt_LC.OpenDialog(LogisticCorrectionLine_LT.Count(), PostLbl);

        if LogisticCorrectionLine_LT.FindSet(true) then begin
            GetPostingNo(LogisticCorrectionHeader_PT, PostingNo_L, PostingNoSeries_L);
            CreatePostedDocument(LogisticCorrectionHeader_PT, PostedLogCorrectionHeader_LT, PostingNo_L, PostingNoSeries_L); //Geb. Beleg
            repeat
                case LogisticCorrectionLine_LT."Entry Type" of
                    LogisticCorrectionLine_LT."Entry Type"::"Positive Adjmt.",
                    LogisticCorrectionLine_LT."Entry Type"::"Negative Adjmt.":
                        begin
                            LogisticCorrectionLine_LT.TestField("Reason Code");
                            CreateItemJnlLine(LogisticCorrectionHeader_PT,
                                               LogisticCorrectionLine_LT,
                                               ItemJournalLine_LT,
                                               LogisticCorrectionHeader_PT.Description,
                                               PostingNo_L,
                                               PostingNoSeries_L);
                        end;
                    else
                        LogisticCorrectionHeader_PT.FieldError("Entry Type");
                end;
                Clear(ItemJnlPostBatch);
                ItemJnlPostBatch.SetSuppressCommit(true);
                ItemJnlPostBatch.Run(ItemJournalLine_LT);
                CreatePostedLines(PostedLogCorrectionHeader_LT, LogisticCorrectionLine_LT); //Geb. Zeilen
                DialogMgt_LC.UpdateDialog(0);
            until LogisticCorrectionLine_LT.Next() = 0;
            DeleteUnpostedDocument(LogisticCorrectionHeader_PT);
            DialogMgt_LC.CloseDialog();
        end;
    end;

    local procedure GetPostingNo(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; var PostingNo_P: Code[20]; var PostingNoSeries_P: Code[20])
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        NoSeriesManagement_LC: Codeunit NoSeriesManagement;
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
            PostingNo_P := NoSeriesManagement_LC.GetNextNo(PostingNoSeries_P, LogisticCorrectionHeader_PT."Posting Date", true);
        end;
    end;

    local procedure CreateItemJnlLine(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr"; LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln"; var ItemJnlIne_PT: Record "Item Journal Line"; Description_P: Text[50]; PostingNo_P: Code[20]; PostingNoSeries_P: Code[20])
    var
        BETFNBEWarehouseSetup: Record "BET FN BE Warehouse Setup";
        BETFNShadowStockMgt: Codeunit "BET FN Shadow Stock Mgt.";
        BETFNLogisticCorrectionMgt: Codeunit "BET FN Logistic Correction Mgt";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        InvPostingGroupCode: Code[20];
        ValueMustNotBeEmptyErr: Label 'The value of the field "%1" of record "%2" must not be empty.', Comment = '%1 = FieldCaption, %2 = RecordId';
    begin
        ItemJnlIne_PT.Init();
        case LogisticCorrectionLine_PT."Entry Type" of
            LogisticCorrectionLine_PT."Entry Type"::"Positive Adjmt.":
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::"Positive Adjmt.");
            LogisticCorrectionLine_PT."Entry Type"::"Negative Adjmt.":
                ItemJnlIne_PT.Validate("Entry Type", ItemJnlIne_PT."Entry Type"::"Negative Adjmt.");
            else
                LogisticCorrectionLine_PT.FieldError("Entry Type");
        end;

        BETFNBEWarehouseSetup.Get();
        if BETFNBEWarehouseSetup."Item Jnl. Batch Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("Item Jnl. Batch Name"));
        if BETFNBEWarehouseSetup."Item Jnl. Template Name" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN BE Warehouse Setup", BETFNBEWarehouseSetup.FieldNo("Item Jnl. Template Name"));

        ItemJnlIne_PT."Journal Template Name" := BETFNBEWarehouseSetup."Item Jnl. Template Name";
        ItemJnlIne_PT."Journal Batch Name" := BETFNBEWarehouseSetup."Item Jnl. Batch Name";


        ItemJnlIne_PT.Validate("Posting Date", LogisticCorrectionLine_PT."Posting Date");
        ItemJnlIne_PT."Document Date" := LogisticCorrectionHeader_PT."Document Date";
        ItemJnlIne_PT.Validate("Document No.", PostingNo_P);
        ItemJnlIne_PT."Posting No. Series" := PostingNoSeries_P;
        ItemJnlIne_PT.Validate("Item No.", LogisticCorrectionLine_PT."Item No.");
        ItemJnlIne_PT.Validate("Location Code", LogisticCorrectionLine_PT."Location Code");
        ItemJnlIne_PT.Validate("Variant Code", LogisticCorrectionLine_PT."Variant Code");
        ItemJnlIne_PT.Validate("Unit of Measure Code", LogisticCorrectionLine_PT."Unit of Measure Code");

        ItemJnlIne_PT.Validate(Quantity, LogisticCorrectionLine_PT.Quantity);
        ItemJnlIne_PT."Gen. Bus. Posting Group" := LogisticCorrectionLine_PT."Gen. Bus. Posting Group";
        ItemJnlIne_PT."Reason Code" := LogisticCorrectionLine_PT."Reason Code";
        ItemJnlIne_PT."Document Line No." := LogisticCorrectionLine_PT."Line No.";
        ItemJnlIne_PT.Description := Description_P;
        if LogisticCorrectionLine_PT."Unit Cost (LCY)" > 0 then
            ItemJnlIne_PT.Validate("Unit Cost", LogisticCorrectionLine_PT."Unit Cost (LCY)");

        ItemJnlIne_PT."Shortcut Dimension 1 Code" := LogisticCorrectionLine_PT."Shortcut Dimension 1 Code";
        ItemJnlIne_PT."Shortcut Dimension 2 Code" := LogisticCorrectionLine_PT."Shortcut Dimension 2 Code";
        ItemJnlIne_PT."Dimension Set ID" := LogisticCorrectionLine_PT."Dimension Set ID";

        if LogisticCorrectionLine_PT."Bin Code" <> '' then
            ItemJnlIne_PT.Validate("Bin Code", LogisticCorrectionLine_PT."Bin Code");

        #region [shadow-stock]
        if BETFNShadowStockMgt.IsShadowLocation(LogisticCorrectionLine_PT."Location Code") then begin
            InvPostingGroupCode := BETFNLogisticCorrectionMgt.GetShadowInvBusPostingGrp(LogisticCorrectionLine_PT."Entry Type", true);
            if ItemJnlIne_PT."Inventory Posting Group" <> InvPostingGroupCode then
                ItemJnlIne_PT."Inventory Posting Group" := InvPostingGroupCode;
        end;
        #endregion [shadow-stock]

        if ItemJnlIne_PT."Location Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJnlIne_PT.FieldCaption("Location Code"), ItemJnlIne_PT.RecordId());
        if ItemJnlIne_PT."Gen. Bus. Posting Group" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJnlIne_PT.FieldCaption("Gen. Bus. Posting Group"), ItemJnlIne_PT.RecordId());
        if ItemJnlIne_PT."Reason Code" = '' then
            Error(ValueMustNotBeEmptyErr, ItemJnlIne_PT.FieldCaption("Reason Code"), ItemJnlIne_PT.RecordId());

        ItemJnlIne_PT.Insert(true);
    end;

    local procedure CallAdjustment(LogisticCorrectionHeader_PT: Record "BET FN Logistic Correction Hdr")
    var
        LogisticCorrectionLine_LT: Record "BET FN Logistic Correction Ln";
        TempItem_LTT: Record Item temporary;
        AdjustCostItemEntries_LR: Report "Adjust Cost - Item Entries";
    begin
        LogisticCorrectionLine_LT.Reset();
        LogisticCorrectionLine_LT.SetRange("Document No.", LogisticCorrectionHeader_PT."No.");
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
        PostedLogCorrectionHeader_PT.LockTable();

        PostedLogCorrectionHeader_PT.Init();
        PostedLogCorrectionHeader_PT.TransferFields(LogisticCorrectionHeader_PT);
        PostedLogCorrectionHeader_PT."No." := PostingNo_P;
        PostedLogCorrectionHeader_PT."No. Series" := PostingNoSeries_P;
        PostedLogCorrectionHeader_PT."Source Document No." := LogisticCorrectionHeader_PT."No.";
        PostedLogCorrectionHeader_PT."Source No. Series" := LogisticCorrectionHeader_PT."No. Series";
        PostedLogCorrectionHeader_PT.Insert(true);
    end;

    local procedure CreatePostedLines(PostedLogCorrectionHeader_PT: Record "BET FN Posted Logistic Cor Hdr"; LogisticCorrectionLine_PT: Record "BET FN Logistic Correction Ln")
    var
        PostedLogCorrectionLine_LT: Record "BET FN Posted Logistic Cor Ln";
    begin
        PostedLogCorrectionLine_LT.LockTable();

        PostedLogCorrectionLine_LT.Init();
        PostedLogCorrectionLine_LT.TransferFields(LogisticCorrectionLine_PT);
        PostedLogCorrectionLine_LT."Document No." := PostedLogCorrectionHeader_PT."No.";
        PostedLogCorrectionLine_LT."Line No." := LogisticCorrectionLine_PT."Line No.";

        PostedLogCorrectionLine_LT."Source Document No." := LogisticCorrectionLine_PT."Document No.";
        PostedLogCorrectionLine_LT."Source Document Line No." := LogisticCorrectionLine_PT."Line No.";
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
}

