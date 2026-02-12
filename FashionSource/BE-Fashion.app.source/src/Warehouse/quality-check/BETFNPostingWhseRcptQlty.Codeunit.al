/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
codeunit 5079236 "BET FN Posting Whse Rcpt Qlty"
{
    Access = Public;
    Permissions = tabledata "BET FN Quality Check Line" = rm,
                      tabledata "BET FN Quality Check Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Journal Line" = r;

    procedure PostNegAdjustments(var QualityCheckHeader_PT: Record "BET FN Quality Check Header")
    var
        QualityCheckLine2_LT: Record "BET FN Quality Check Line";
        QualityCheckLine_LT: Record "BET FN Quality Check Line";
        ItemJnlLine_LT: Record "Item Journal Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ItemJnlPostLine_LC: Codeunit "Item Jnl.-Post Line";
        Total_L: Integer;
        NothingToPostErr: Label 'Nothing to post.';
        PostNegativeAdjustmentsLbl: Label 'Post negative adjustments.';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforePostNegAdjustments(QualityCheckHeader_PT, IsHandled);
        if IsHandled then
            exit;

        QualityCheckHeader_PT.TestField(Finished, false);

        QualityCheckLine_LT.Reset();
        QualityCheckLine_LT.SetRange("Document No.", QualityCheckHeader_PT."No.");
        QualityCheckLine_LT.SetRange("Post Neg. Adjustment", true);
        QualityCheckLine_LT.SetFilter("Qty. Neg. Adjustment", '>%1', 0);
        if QualityCheckLine_LT.FindSet() then begin
            Total_L := QualityCheckLine_LT.Count();
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(Total_L, PostNegativeAdjustmentsLbl);
            Clear(ItemJnlPostLine_LC);
            repeat
                QualityCheckLine_LT.TestField("Neg. Adj. Reason Code");
                CreateItemJnlLineNegAdj(ItemJnlLine_LT, QualityCheckLine_LT);

                OnBeforePostNegAdjustmentsLine(ItemJnlLine_LT, QualityCheckLine_LT, QualityCheckHeader_PT);

                ItemJnlPostLine_LC.Run(ItemJnlLine_LT);

                //Zeile aktualisieren
                QualityCheckLine2_LT.Reset();
                QualityCheckLine2_LT.ReadIsolation := QualityCheckLine2_LT.ReadIsolation::UpdLock;
                QualityCheckLine2_LT.Get(QualityCheckLine_LT."Document No.", QualityCheckLine_LT."Line No.");
                QualityCheckLine2_LT."Post Neg. Adjustment" := false;
                QualityCheckLine2_LT."Neg. Adjustment Posted" := true;
                QualityCheckLine2_LT."Neg. Adjmt. Posting Date" := WorkDate();

                OnAfterPostNegAdjustmentsLine(QualityCheckHeader_PT, QualityCheckLine2_LT);

                QualityCheckLine2_LT.Modify();

                DialogMgt_LC.UpdateDialog(0);
            until QualityCheckLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end else
            Error(NothingToPostErr);
    end;

    local procedure CreateItemJnlLineNegAdj(var ItemJnlLine_PT: Record "Item Journal Line"; QualityCheckLine_PT: Record "BET FN Quality Check Line")
    var
        QualityCheckSetup_LT: Record "BET FN Quality Check Setup";
        Item_LT: Record Item;
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        IsHandled: Boolean;
    begin
        Clear(ItemJnlLine_PT);
        ItemJnlLine_PT.Reset();

        ItemJnlLine_PT.Init();
        ItemJnlLine_PT.Validate("Entry Type", ItemJnlLine_PT."Entry Type"::"Negative Adjmt.");
        ItemJnlLine_PT.Validate("Posting Date", WorkDate());
        ItemJnlLine_PT.Validate("Document No.", QualityCheckLine_PT."Document No.");
        ItemJnlLine_PT.Validate("Item No.", QualityCheckLine_PT."Item No.");
        ItemJnlLine_PT.Validate("Location Code", QualityCheckLine_PT."QM Location Code");
        ItemJnlLine_PT.Validate("Variant Code", QualityCheckLine_PT."Variant Code");
        ItemJnlLine_PT.Validate("Reason Code", QualityCheckLine_PT."Neg. Adj. Reason Code");
        ItemJnlLine_PT.Validate(Quantity, QualityCheckLine_PT."Qty. Neg. Adjustment");
        ItemJnlLine_PT."Document Line No." := QualityCheckLine_PT."Line No.";
        ItemJnlLine_PT."BET FN Origin Purchase Ord No" := QualityCheckLine_PT."Order No.";

        IsHandled := false;
        OnCreateItemJnlLineNegAdjBeforeGetItem(ItemJnlLine_PT, QualityCheckLine_PT, Item_LT, IsHandled);
        if not IsHandled then
            if Item_LT.Get(QualityCheckLine_PT."Item No.") then
                ItemJnlLine_PT.Validate("Shortcut Dimension 1 Code", Item_LT."Global Dimension 1 Code");

        QualityCheckSetup_LT.Get();
        if QualityCheckSetup_LT."Quality Check Doc.PostingGroup" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Quality Check Setup", QualityCheckSetup_LT.FieldNo("Quality Check Doc.PostingGroup"));
        ItemJnlLine_PT.Validate("Gen. Bus. Posting Group", QualityCheckSetup_LT."Quality Check Doc.PostingGroup");

        ItemJnlLine_PT.TestField("Location Code");
    end;

    [Obsolete('#14899 Pending removal - procedure will be removed.')]
    procedure PostTransferOrder(TransferHeader_PT: Record "Transfer Header")
    var
        TransferOrderWithoutTransfer_LC: Codeunit "BET FN TransfOrd Without Trans";
        BETFNTransOrdPostShptFct: Codeunit "BET FN Trans Ord Post Shpt Fct";
    begin
        if TransferHeader_PT."In-Transit Code" = '' then
            TransferOrderWithoutTransfer_LC.Run(TransferHeader_PT)
        else begin
            Clear(BETFNTransOrdPostShptFct);
            BETFNTransOrdPostShptFct.CallTransOrdPostShipmentWithSupressedCommit(TransferHeader_PT);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostNegAdjustments(var BETFNQualityCheckHeader: Record "BET FN Quality Check Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostNegAdjustmentsLine(var BETFNQualityCheckHeader: Record "BET FN Quality Check Header"; var BETFNQualityCheckLine: Record "BET FN Quality Check Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePostNegAdjustmentsLine(var ItemJournalLine: Record "Item Journal Line"; BETFNQualityCheckLine: Record "BET FN Quality Check Line"; BETFNQualityCheckHeader: Record "BET FN Quality Check Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateItemJnlLineNegAdjBeforeGetItem(var ItemJnlLine_PT: Record "Item Journal Line"; QualityCheckLine_PT: Record "BET FN Quality Check Line"; var Item_PT: Record Item; var IsHandled: Boolean)
    begin
    end;
}

