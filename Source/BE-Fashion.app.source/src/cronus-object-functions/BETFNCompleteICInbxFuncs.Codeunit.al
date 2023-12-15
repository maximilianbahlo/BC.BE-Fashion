/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138676 "BET FN Complete IC Inbx Funcs"
{


    procedure ProcessICInboxTransaction(var ICInboxTransaction_PT: Record "IC Inbox Transaction")
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
        BETFNICDSFNICMgt: Codeunit "BET FN ICDS FN IC Mgt.";
        ICPostingMgt_LC: Codeunit "BET FN Intercompany Post Mgt";
    begin
        // beterna SKe 05.07.2019
        // FN IC IC Inbox Verarbeitung
        if not ICSetup_LT.Get() then
            exit;

        if not ICSetup_LT."Use Fashion IC" then
            exit;

        case true of
            ICPostingMgt_LC.CheckIfInboxTransIsSalesOrder(ICInboxTransaction_PT):
                ICPostingMgt_LC.UpdateICDocsFromSourceDoc(ICInboxTransaction_PT);
            ICPostingMgt_LC.CheckIfInboxTransIsPurchRcpt(ICInboxTransaction_PT):
                ICPostingMgt_LC.CreateWhseRcptFromInboxTrans(ICInboxTransaction_PT);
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

    procedure CopyFieldsInBox2HandledInbox(var HandledICInboxTrans: Record "Handled IC Inbox Trans."; InboxTransaction: Record "IC Inbox Transaction")
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        BETFNICWhseReceiptBuf: Codeunit "BET FN IC Whse Receipt Buf";
    begin
        BETFNICWhseReceiptBuf.GetWarehouseReceiptHeader(WarehouseReceiptHeader); // Single Instance
        BETFNICWhseReceiptBuf.ClearBuffer();

        HandledICInboxTrans."BET FN Warehouse Receipt No" := WarehouseReceiptHeader."No.";
        HandledICInboxTrans."BET FN Delete Sales Order No" := InboxTransaction."BET FN Delete Sales Order No";
        HandledICInboxTrans."BET FN Delete Purchase Ord No" := InboxTransaction."BET FN Delete Purchase Ord No";
        HandledICInboxTrans."BET FN Undo Return Shipment No" := InboxTransaction."BET FN Undo Return Shipment No";
        HandledICInboxTrans."BET FN ReOpen Sales Document" := InboxTransaction."BET FN ReOpen Sales Document";
        HandledICInboxTrans."BET FN Delete S. Return O. No." := InboxTransaction."BET FN Delete S. Return O. No.";
    end;
}

