/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138673 "ICInboxOutboxMgt Functions"
{
    // beterna SKe 27.06.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure DisableCreateOutboxSalesInvTrans(var SalesInvHdr: Record "Sales Invoice Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 27.06.2019
        // CreateOutboxSalesInvTrans() deaktivieren
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    [Scope('OnPrem')]
    procedure DisableCreateOutboxSalesCrMemoTrans(var SalesCrMemoHdr: Record "Sales Cr.Memo Header"; var IsHandled: Boolean)
    var
        ICSetup_LT: Record "IC Setup";
    begin
        // beterna SKe 27.06.2019
        // CreateOutboxSalesCrMemoTrans() deaktivieren
        if ICSetup_LT.Get() then
            IsHandled := ICSetup_LT."Use Fashion IC"
        else
            IsHandled := false;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInOutboxTransToInbox(ICOutboxTrans_PT: Record "IC Outbox Transaction"; var ICInboxTrans_PT: Record "IC Inbox Transaction")
    begin
        // beterna SKe 27.06.2019
        // FN-Felder in OutboxTransToInbox() füllen
        ICInboxTrans_PT."Delete Sales Order No." := ICOutboxTrans_PT."Delete Sales Order No.";
        ICInboxTrans_PT."Undo Return Shipment No." := ICOutboxTrans_PT."Undo Return Shipment No.";
        ICInboxTrans_PT.Park := ICOutboxTrans_PT.Park;
        ICInboxTrans_PT."Delete Purch. Order No." := ICOutboxTrans_PT."Delete Purch. Order No.";
        ICInboxTrans_PT."Document Type FN" := ICOutboxTrans_PT."Document Type FN";
    end;

    [Scope('OnPrem')]
    procedure MoveItemChargeOutboxToInbox(ICOutboxTransaction_PT: Record "IC Outbox Transaction")
    var
        ICOutboxItemChargeAs_LT: Record "IC Outbox Item Charge As.";
        ICInboxItemChargeAs_LT: Record "IC Inbox Item Charge As.";
        ICPartner_LT: Record "IC Partner";
    begin
        // BEDAV THK 17.02.17
        // IC-Eingang Artikel Zu-/Abschl.-Zuweisung aus IC Ausgang kopieren
        if not ICPartner_LT.Get(ICOutboxTransaction_PT."IC Partner Code") then
            exit;

        if (ICPartner_LT."Inbox Type" <> ICPartner_LT."Inbox Type"::Database) or (ICPartner_LT."Inbox Details" = '') then
            exit;

        ICInboxItemChargeAs_LT.LockTable();
        ICInboxItemChargeAs_LT.Reset();
        ICInboxItemChargeAs_LT.ChangeCompany(ICPartner_LT."Inbox Details");
        ICOutboxItemChargeAs_LT.Reset();
        ICOutboxItemChargeAs_LT.SetRange("IC Transaction No.", ICOutboxTransaction_PT."Transaction No.");
        if ICOutboxItemChargeAs_LT.FindSet(true, false) then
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

