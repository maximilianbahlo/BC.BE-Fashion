/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138676 "BET FN Complete IC Inbx Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Intercompany Setup" = r,
                  tabledata "IC Inbox Transaction" = r;

    /// <summary>
    /// ProcessICInboxTransaction.
    /// </summary>
    /// <param name="ICInboxTransaction_PT">VAR Record "IC Inbox Transaction".</param>
    [Obsolete('#31773 Pending removal - Replaced by ProcessICInboxTransaction(var HandledICInboxTrans; InboxTransaction)', '24.0')]
    procedure ProcessICInboxTransaction(var ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not ICSetup_LT.Get() then
            exit;

        if not ICSetup_LT."Use Fashion IC" then
            exit;

        case true of
            ICPostingMgt_LC.CheckIfInboxTransIsSalesOrder(ICInboxTransaction_PT):
                ICPostingMgt_LC.UpdateICDocsFromSourceDoc(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsPurchRcpt(ICInboxTransaction_PT):
#pragma warning disable AL0432
                ICPostingMgt_LC.CreateWhseRcptFromInboxTrans(ICInboxTransaction_PT);
#pragma warning restore AL0432
            ICPostingMgt_LC.CheckIfInboxTransIsInvoice(ICInboxTransaction_PT):
                ICPostingMgt_LC.CreatePurchInvFromInboxTrans(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsRetRcpt(ICInboxTransaction_PT):
                ICPostingMgt_LC.CreateRetOrderFromInboxTrans(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsRetShpmt(ICInboxTransaction_PT):
                ICPostingMgt_LC.UndoRetShpmtFromInboxTrans(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsCrMemo(ICInboxTransaction_PT):
                ICPostingMgt_LC.CreatePurchCrMemFromInboxTrans(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsPurchOrder(ICInboxTransaction_PT):
                ICPostingMgt_LC.UpdateICDocsFromDestinationDoc(ICInboxTransaction_PT);
            BETFNICDSFNICMgt.CheckIfInboxTransIsSalesReturnOrder(ICInboxTransaction_PT):
                BETFNICDSFNICMgt.UpdateSalesReturnOrderFromSourceDoc(ICInboxTransaction_PT);
            BETFNICDSFNICMgt.CheckIfInboxTransIsReturnReceipt(ICInboxTransaction_PT):
                BETFNICDSFNICMgt.PostPurchaseReturnOrder(ICInboxTransaction_PT);
        end;
        ICInboxTransaction_PT.Get(ICInboxTransaction_PT."Transaction No.", ICInboxTransaction_PT."IC Partner Code",
          ICInboxTransaction_PT."Transaction Source", ICInboxTransaction_PT."Document Type");
    end;

    /// <summary>
    /// CopyFieldsInBox2HandledInbox.
    /// </summary>
    /// <param name="HandledICInboxTrans">VAR Record "Handled IC Inbox Trans.".</param>
    /// <param name="InboxTransaction">Record "IC Inbox Transaction".</param>
    procedure CopyFieldsInBox2HandledInbox(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; InboxTransaction: Record "IC Inbox Transaction")
    begin
        // HandledICInboxTrans."BET FN Warehouse Receipt No" := InboxTransaction."BET FN Warehouse Receipt No"; // already filled in HandledICInboxTrans
        HandledICInboxTrans."BET FN Delete Sales Order No" := InboxTransaction."BET FN Delete Sales Order No";
        HandledICInboxTrans."BET FN Delete Purchase Ord No" := InboxTransaction."BET FN Delete Purchase Ord No";
        HandledICInboxTrans."BET FN Undo Return Shipment No" := InboxTransaction."BET FN Undo Return Shipment No";
        HandledICInboxTrans."BET FN ReOpen Sales Document" := InboxTransaction."BET FN ReOpen Sales Document";
        HandledICInboxTrans."BET FN Delete S. Return O. No." := InboxTransaction."BET FN Delete S. Return O. No.";
    end;


    /// <summary>
    /// ProcessICInboxTransaction.
    /// </summary>
    /// <param name="HandledICInboxTrans">VAR Record "Handled IC Inbox Trans.".</param>
    /// <param name="ICInboxTransaction">Record "IC Inbox Transaction".</param>
    procedure ProcessICInboxTransaction(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; ICInboxTransaction: Record "IC Inbox Transaction")
    var
        BETFNIntercompanySetup: Record "BET FN Intercompany Setup";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        BETFNIntercompanyPostMgt: Codeunit "BET FN Intercompany Post Mgt";
    begin
        if not BETFNIntercompanySetup.Get() then
            exit;

        if not BETFNIntercompanySetup."Use Fashion IC" then
            exit;

        case true of
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsSalesOrder(ICInboxTransaction):
                BETFNIntercompanyPostMgt.UpdateICDocsFromSourceDoc(ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsPurchRcpt(ICInboxTransaction):
                BETFNIntercompanyPostMgt.CreateWhseRcptFromInboxTrans(HandledICInboxTrans, ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsInvoice(ICInboxTransaction):
                BETFNIntercompanyPostMgt.CreatePurchInvFromInboxTrans(ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsRetRcpt(ICInboxTransaction):
                BETFNIntercompanyPostMgt.CreateRetOrderFromInboxTrans(ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsRetShpmt(ICInboxTransaction):
                BETFNIntercompanyPostMgt.UndoRetShpmtFromInboxTrans(ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsCrMemo(ICInboxTransaction):
                BETFNIntercompanyPostMgt.CreatePurchCrMemFromInboxTrans(ICInboxTransaction);
            BETFNIntercompanyPostMgt.CheckIfInboxTransIsPurchOrder(ICInboxTransaction):
                BETFNIntercompanyPostMgt.UpdateICDocsFromDestinationDoc(ICInboxTransaction);
            BETFNICDSFNICMgt.CheckIfInboxTransIsSalesReturnOrder(ICInboxTransaction):
                BETFNICDSFNICMgt.UpdateSalesReturnOrderFromSourceDoc(ICInboxTransaction);
            BETFNICDSFNICMgt.CheckIfInboxTransIsReturnReceipt(ICInboxTransaction):
                BETFNICDSFNICMgt.PostPurchaseReturnOrder(ICInboxTransaction);
        end;
        ICInboxTransaction.Get(ICInboxTransaction."Transaction No.", ICInboxTransaction."IC Partner Code",
          ICInboxTransaction."Transaction Source", ICInboxTransaction."Document Type");
    end;
}

