/// <summary>
/// [store-manager]
/// Used as a job queue. 
/// 1. Delete all Documents with an creation-date and last-modifed-date older then the specified date formula and has no lines.
/// 2. Delete all Contacts with an creation-date and last-modifed-date older then the specified date formula and has no name or Company Name.
/// </summary>
codeunit 5079360 "BET FN Del Old Docs With No Ln"
{
    Access = Public;
    Permissions = tabledata "BET FN Item Request Header" = rd,
                      tabledata "BET FN Item Request Line" = r,
                      tabledata "BET FN Label Print Job Header" = rd,
                      tabledata "BET FN Label Print Job Line" = r,
                      tabledata "BET FN Mob Storemanager Setup" = r,
                      tabledata "BET FN Replenishment Header" = rd,
                      tabledata "BET FN Replenishment Line" = r,
                      tabledata "Contact" = rd,
                      tabledata "Transfer Header" = rd,
                      tabledata "Transfer Line" = r,
                      tabledata "Warehouse Receipt Header" = rd,
                      tabledata "Warehouse Receipt Line" = r;

    trigger OnRun()
    var
        BETFNMobStoremanagerSetup: Record "BET FN Mob Storemanager Setup";
        DelAllBeforeThisDate: DateTime;
    begin
        BETFNMobStoremanagerSetup.Get();

        // Check if the job queue is specified to run
        BETFNMobStoremanagerSetup.TestField("Delete Old and Empty Docs");

        // Check if all mandatory fields are filled to perform the job queue
        BETFNMobStoremanagerSetup.TestField("Delete Old Docs Date Formula");

        DelAllBeforeThisDate := CreateDateTime(CalcDate(BETFNMobStoremanagerSetup."Delete Old Docs Date Formula", WorkDate()), 0T);

        // Delete all Warehouse Receipts with no lines 
        DelAllWhseReceiptHeaderWithNoLine(DelAllBeforeThisDate);

        // Delete all Transfer Orders with no lines
        DelAllTransferOrdersWithNoLine(DelAllBeforeThisDate);

        // Delete all Item Requests with no lines
        DelAllItemRequestsWithNoLine(DelAllBeforeThisDate);

        // Delete all Label Print Jobs with no lines
        DelAllLabelPrintJobsWithNoLine(DelAllBeforeThisDate);

        // Delete all Replenishments with no lines
        DelAllReplenishmentsWithNoLine(DelAllBeforeThisDate);

        // Delete all Contacts with no name or Company Name
        DelAllContactsWithNoNameOrCompanyName(DelAllBeforeThisDate);
    end;

    local procedure DelAllWhseReceiptHeaderWithNoLine(DelAllBeforeThisDate: DateTime)
    var
        WarehouseReceiptHeader: Record "Warehouse Receipt Header";
        WarehouseReceiptLine: Record "Warehouse Receipt Line";
    begin
        WarehouseReceiptHeader.Reset();
        WarehouseReceiptHeader.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        WarehouseReceiptHeader.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not WarehouseReceiptHeader.FindSet(true) then
            exit;
        repeat
            Clear(WarehouseReceiptLine);
            WarehouseReceiptLine.SetRange("No.", WarehouseReceiptHeader."No.");
            if WarehouseReceiptLine.IsEmpty() then
                WarehouseReceiptHeader.Delete(true);
        until WarehouseReceiptHeader.Next() = 0;
    end;

    local procedure DelAllTransferOrdersWithNoLine(DelAllBeforeThisDate: DateTime)
    var
        TransferHeader: Record "Transfer Header";
        TransferLine: Record "Transfer Line";
    begin
        TransferHeader.Reset();
        TransferHeader.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        TransferHeader.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not TransferHeader.FindSet(true) then
            exit;
        repeat
            Clear(TransferLine);
            TransferLine.SetRange("Document No.", TransferHeader."No.");
            if TransferLine.IsEmpty() then
                TransferHeader.Delete(true);
        until TransferHeader.Next() = 0;
    end;

    local procedure DelAllItemRequestsWithNoLine(DelAllBeforeThisDate: DateTime)
    var
        BETFNItemRequestHeader: Record "BET FN Item Request Header";
        BETFNItemRequestLine: Record "BET FN Item Request Line";
    begin
        BETFNItemRequestHeader.Reset();
        BETFNItemRequestHeader.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        BETFNItemRequestHeader.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not BETFNItemRequestHeader.FindSet(true) then
            exit;
        repeat
            Clear(BETFNItemRequestLine);
            BETFNItemRequestLine.SetRange("Document No.", BETFNItemRequestHeader."No.");
            if BETFNItemRequestLine.IsEmpty() then
                BETFNItemRequestHeader.Delete(true);
        until BETFNItemRequestHeader.Next() = 0;
    end;

    local procedure DelAllLabelPrintJobsWithNoLine(DelAllBeforeThisDate: DateTime)
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        BETFNLabelPrintJobHeader.Reset();
        BETFNLabelPrintJobHeader.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        BETFNLabelPrintJobHeader.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not BETFNLabelPrintJobHeader.FindSet(true) then
            exit;
        repeat
            Clear(BETFNLabelPrintJobLine);
            BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
            if BETFNLabelPrintJobLine.IsEmpty() then
                BETFNLabelPrintJobHeader.Delete(true);
        until BETFNLabelPrintJobHeader.Next() = 0;
    end;

    local procedure DelAllReplenishmentsWithNoLine(DelAllBeforeThisDate: DateTime)
    var
        BETFNReplenishmentHeader: Record "BET FN Replenishment Header";
        BETFNReplenishmentLine: Record "BET FN Replenishment Line";
    begin
        BETFNReplenishmentHeader.Reset();
        BETFNReplenishmentHeader.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        BETFNReplenishmentHeader.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not BETFNReplenishmentHeader.FindSet(true) then
            exit;
        repeat
            Clear(BETFNReplenishmentLine);
            BETFNReplenishmentLine.SetRange("Document No.", BETFNReplenishmentHeader."No.");
            if BETFNReplenishmentLine.IsEmpty() then
                BETFNReplenishmentHeader.Delete(true);
        until BETFNReplenishmentHeader.Next() = 0;
    end;

    local procedure DelAllContactsWithNoNameOrCompanyName(DelAllBeforeThisDate: DateTime)
    var
        Contact: Record Contact;
    begin
        Contact.Reset();
        Contact.SetRange(Name, '');
        Contact.SetRange("Company No.", '');
        Contact.SetFilter(SystemCreatedAt, '<%1', DelAllBeforeThisDate);
        Contact.SetFilter(SystemModifiedAt, '<%1', DelAllBeforeThisDate);
        if not Contact.FindSet(true) then
            exit;
        repeat
            Contact.Delete(true);
        until Contact.Next() = 0;
    end;
}