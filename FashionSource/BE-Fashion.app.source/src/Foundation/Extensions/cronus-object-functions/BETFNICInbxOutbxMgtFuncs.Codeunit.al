/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138673 "BET FN IC Inbx Outbx Mgt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN IC Inbox Item Chrg" = ri,
                      tabledata "BET FN IC Outbx Item Chrg" = rm,
                      tabledata "BET FN Intercompany Setup" = r,
                      tabledata "IC Partner" = r;

    /// <summary>
    /// DisableCreateOutboxSalesInvTrans.
    /// </summary>
    /// <param name="SalesInvHdr">VAR Record "Sales Invoice Header".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure DisableCreateOutboxSalesInvTrans(var SalesInvHdr: Record "Sales Invoice Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        // CreateOutboxSalesInvTrans() deaktivieren
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    /// <summary>
    /// DisableCreateOutboxSalesCrMemoTrans.
    /// </summary>
    /// <param name="SalesCrMemoHdr">VAR Record "Sales Cr.Memo Header".</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure DisableCreateOutboxSalesCrMemoTrans(var SalesCrMemoHdr: Record "Sales Cr.Memo Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "BET FN Intercompany Setup";
    begin
        // CreateOutboxSalesCrMemoTrans() deaktivieren
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    /// <summary>
    /// FillFNFieldsInOutboxTransToInbox.
    /// </summary>
    /// <param name="ICOutboxTrans_PT">Record "IC Outbox Transaction".</param>
    /// <param name="ICInboxTrans_PT">VAR Record "IC Inbox Transaction".</param>
    procedure FillFNFieldsInOutboxTransToInbox(ICOutboxTrans_PT: Record "IC Outbox Transaction"; var ICInboxTrans_PT: Record "IC Inbox Transaction")
    var
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // FN-Felder in OutboxTransToInbox() füllen
        ICInboxTrans_PT."BET FN Delete Sales Order No" := ICOutboxTrans_PT."BET FN Delete Sales Order No";
        ICInboxTrans_PT."BET FN Undo Return Shipment No" := ICOutboxTrans_PT."BET FN Undo Return Shipment No";
        ICInboxTrans_PT."BET FN Park" := ICOutboxTrans_PT."BET FN Park";
        ICInboxTrans_PT."BET FN Delete Purchase Ord No" := ICOutboxTrans_PT."BET FN Delete Purchase Ord No";
        ICInboxTrans_PT."Document Type" := ICOutboxTrans_PT."Document Type";
        ICInboxTrans_PT."BET FN ReOpen Sales Document" := ICOutboxTrans_PT."BET FN ReOpen Sales Document";
        ICInboxTrans_PT."BET FN Delete S. Return O. No." := ICOutboxTrans_PT."BET FN Delete S. Return O. No.";
    end;

    /// <summary>
    /// MoveItemChargeOutboxToInbox.
    /// </summary>
    /// <param name="ICOutboxTransaction_PT">Record "IC Outbox Transaction".</param>
    procedure MoveItemChargeOutboxToInbox(ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        ICInboxItemChargeAs_LT: Record "BET FN IC Inbox Item Chrg";
        ICOutboxItemChargeAs_LT: Record "BET FN IC Outbx Item Chrg";
        ICPartner_LT: Record "IC Partner";
        ICSetup: Record "BET FN Intercompany Setup";
    begin
        if not ICSetup.Get() then
            exit;

        if not ICSetup."Use Fashion IC" then
            exit;

        // IC-Eingang Artikel Zu-/Abschl.-Zuweisung aus IC Ausgang kopieren
        if not ICPartner_LT.Get(ICOutboxTransaction_PT."IC Partner Code") then
            exit;

        if (ICPartner_LT."Inbox Type" <> ICPartner_LT."Inbox Type"::Database) or (ICPartner_LT."Inbox Details" = '') then
            exit;

        ICInboxItemChargeAs_LT.Reset();
        ICInboxItemChargeAs_LT.ChangeCompany(ICPartner_LT."Inbox Details");

        ICOutboxItemChargeAs_LT.Reset();
        ICOutboxItemChargeAs_LT.SetRange("IC Transaction No.", ICOutboxTransaction_PT."Transaction No.");

        if ICOutboxItemChargeAs_LT.FindSet(true) then
            repeat
                ICInboxItemChargeAs_LT.Init();
                ICInboxItemChargeAs_LT.TransferFields(ICOutboxItemChargeAs_LT);

                case ICOutboxItemChargeAs_LT.Type of
                    ICOutboxItemChargeAs_LT.Type::Purchase:
                        ICInboxItemChargeAs_LT.Type := ICInboxItemChargeAs_LT.Type::Sale;
                    ICOutboxItemChargeAs_LT.Type::Sale:
                        ICInboxItemChargeAs_LT.Type := ICInboxItemChargeAs_LT.Type::Purchase;
                end;

                ICInboxItemChargeAs_LT.Insert();

                ICOutboxItemChargeAs_LT.Handled := true;
                ICOutboxItemChargeAs_LT.Modify();
            until ICOutboxItemChargeAs_LT.Next() = 0;
    end;
}

