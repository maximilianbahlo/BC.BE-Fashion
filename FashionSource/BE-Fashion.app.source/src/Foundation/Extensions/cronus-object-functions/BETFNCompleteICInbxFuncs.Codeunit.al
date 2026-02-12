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
    /// CopyFieldsInBox2HandledInbox.
    /// </summary>
    /// <param name="HandledICInboxTrans">VAR Record "Handled IC Inbox Trans.".</param>
    /// <param name="InboxTransaction">Record "IC Inbox Transaction".</param>
    procedure CopyFieldsInBox2HandledInbox(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; InboxTransaction: Record "IC Inbox Transaction")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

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

