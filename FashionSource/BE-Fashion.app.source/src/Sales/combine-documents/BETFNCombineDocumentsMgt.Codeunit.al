/// <summary>
/// [combine-documents]
/// Modules: 
/// </summary>
codeunit 5079283 "BET FN Combine Documents Mgt."
{
    Access = Public;
    Permissions = tabledata "BET FN Combine Documents Plan." = r,
                      tabledata "Customer" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Shipment Header" = r;

    trigger OnRun()
    begin
        BatchCombineDocuments();
    end;

    /// <summary>
    /// Batch processing of all Combine Documents Plans where the Customer is marked for "Combine Shipments" and the Next Execution Date is not later than the WorkDate.
    /// </summary>
    local procedure BatchCombineDocuments()
    var
        BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.";
        Customer: Record Customer;
    begin
        Customer.Reset();
        Customer.SetRange("Combine Shipments", true);
        if Customer.FindSet(false) then
            repeat
                BETFNCombineDocumentsPlan.Reset();
                BETFNCombineDocumentsPlan.SetRange("Customer No.", Customer."No.");
                if BETFNCombineDocumentsPlan.FindSet(true) then
                    repeat
                        if (BETFNCombineDocumentsPlan."Next Execution Date" <> 0D) and (BETFNCombineDocumentsPlan."Next Execution Date" <= WorkDate()) then
                            CombineDocumentsForSinglePlan(BETFNCombineDocumentsPlan);
                    until BETFNCombineDocumentsPlan.Next() = 0;
            until Customer.Next() = 0;
    end;

    /// <summary>
    /// Calls the appropriate sub-procedure to combine either Sales Shipments or Return Receipts, as specified by the Combine Documents Plan.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record that specifies the relevant documents.</param>
    local procedure CombineDocumentsForSinglePlan(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    begin
        if (BETFNCombineDocumentsPlan."Document Type" = BETFNCombineDocumentsPlan."Document Type"::Shipments) then
            CombineShipmentsForSinglePlan(BETFNCombineDocumentsPlan)
        else
            CombineReturnReceiptsForSinglePlan(BETFNCombineDocumentsPlan);
    end;

    /// <summary>
    /// Runs the Report "Combine Shipments" for all documents specified by the Combine Documents Plan.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record that specifies the relevant documents.</param>
    local procedure CombineShipmentsForSinglePlan(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    var
        SalesHeader: Record "Sales Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        CombineShipments: Report "Combine Shipments";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("Combine Shipments", true);
        SalesHeader.SetRange("Bill-to Customer No.", BETFNCombineDocumentsPlan."Customer No.");

        if BETFNCombineDocumentsPlan."Filter Date On" = BETFNCombineDocumentsPlan."Filter Date On"::"Order Date" then
            SalesHeader.SetFilter("Order Date", '..%1', BETFNCombineDocumentsPlan."Calculation Until")
        else begin
            SalesShipmentHeader.Reset();
            SalesShipmentHeader.SetFilter("Posting Date", '..%1', BETFNCombineDocumentsPlan."Calculation Until");

            CombineShipments.SetTableView(SalesShipmentHeader);
        end;

        CombineShipments.SetTableView(SalesHeader);
        CombineShipments.InitializeRequest(WorkDate(), WorkDate(), false, BETFNCombineDocumentsPlan."Automatic Document Posting", false, false);
        CombineShipments.UseRequestPage(false);
        CombineShipments.Run();

        UpdateAfterExecution(BETFNCombineDocumentsPlan);
    end;

    /// <summary>
    /// Runs the Report "Combine Return Receipts" for all documents specified by the Combine Documents Plan.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record that specifies the relevant documents.</param>
    local procedure CombineReturnReceiptsForSinglePlan(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    var
        ReturnReceiptHeader: Record "Return Receipt Header";
        SalesHeader: Record "Sales Header";
        CombineReturnReceipts: Report "Combine Return Receipts";
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::"Return Order");
        SalesHeader.SetRange("Combine Shipments", true);
        SalesHeader.SetRange("Bill-to Customer No.", BETFNCombineDocumentsPlan."Customer No.");

        if BETFNCombineDocumentsPlan."Filter Date On" = BETFNCombineDocumentsPlan."Filter Date On"::"Order Date" then
            SalesHeader.SetFilter("Order Date", '..%1', BETFNCombineDocumentsPlan."Calculation Until")
        else begin
            ReturnReceiptHeader.Reset();
            ReturnReceiptHeader.SetFilter("Posting Date", '..%1', BETFNCombineDocumentsPlan."Calculation Until");

            CombineReturnReceipts.SetTableView(ReturnReceiptHeader);
        end;

        CombineReturnReceipts.SetTableView(SalesHeader);
        CombineReturnReceipts.InitializeRequest(WorkDate(), WorkDate(), false, BETFNCombineDocumentsPlan."Automatic Document Posting");
        CombineReturnReceipts.UseRequestPage(false);
        CombineReturnReceipts.Run();

        UpdateAfterExecution(BETFNCombineDocumentsPlan);
    end;

    /// <summary>
    /// Updates the Date(Time) fields of the Combine Documents Plan after a successful execution.
    /// </summary>
    /// <param name="BETFNCombineDocumentsPlan">Record to be updated.</param>
    local procedure UpdateAfterExecution(var BETFNCombineDocumentsPlan: Record "BET FN Combine Documents Plan.")
    begin
        BETFNCombineDocumentsPlan."Last Execution" := CurrentDateTime();
        if BETFNCombineDocumentsPlan."Next Execution Date" < WorkDate() then
            BETFNCombineDocumentsPlan."Next Execution Date" := WorkDate();

        BETFNCombineDocumentsPlan.IncreaseDocumentDate(BETFNCombineDocumentsPlan);  //includes Modify
    end;
}
