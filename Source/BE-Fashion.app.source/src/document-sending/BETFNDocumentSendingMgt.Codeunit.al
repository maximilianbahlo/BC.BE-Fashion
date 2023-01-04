/// <summary>
/// Provides functionality for document sending.
/// 
/// Modules: [document-sending]
/// </summary>
codeunit 5079279 "BET FN Document Sending Mgt"
{
    Permissions = TableData "Sales Invoice Header" = rm,
                  TableData "Sales Cr.Memo Header" = rm;

    procedure SetPrintedOnSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        // Fashion BEDAV SF 29.03.16
        if SalesInvoiceHeader."BET FN To Print" then
            SalesInvoiceHeader."BET FN Printed" := true;
    end;

    procedure SetToPrintOnSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        SalesInvoiceHeader."BET FN To Print" := CheckToPrintDocument(SalesInvoiceHeader."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Invoice");
    end;

    procedure SetPrintedOnSalesCrMemoHeader(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        // Fashion BEDAV SF 29.03.16
        if SalesCrMemoHeader."BET FN To Print" then
            SalesCrMemoHeader."BET FN Printed" := true;
    end;

    procedure SetToPrintOnSalesCrMemoHeader(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        SalesCrMemoHeader."BET FN To Print" := CheckToPrintDocument(SalesCrMemoHeader."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Cr.Memo");
    end;

    /// <summary>
    /// Checks whether it is necessary to send an Email to a customer.
    /// </summary>
    /// <param name="Customer">The customer to send to.</param>
    /// <param name="DocumentType">The document type.</param>
    /// <returns>True if sending is necessary, false otherwise.</returns>
    procedure SendEmailToCustomer(Customer: Record Customer; DocumentType: Enum "BET FN Document Delivery Types"): Boolean
    var
        TypeofSendDocument: Record "BET FN Type Of Send Document";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        case DocumentType of
            DocumentType::"Sales Invoice":
                begin
                    if Customer."BET FN Type Of Send Invoice" = '' then
                        exit(false);

                    if not TypeofSendDocument.Get(Customer."BET FN Type Of Send Invoice") then
                        exit(false);

                end;
            DocumentType::"Sales Cr.Memo":
                begin
                    if Customer."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not TypeofSendDocument.Get(Customer."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
            else begin
                    IsHandled := false;
                    OnElseSendEMailToCustomer(Customer, DocumentType, Result, IsHandled);
                    if IsHandled then
                        exit(Result)
                    else
                        exit(false);
                end;
        end;

        if not TypeofSendDocument."E-Mail" then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Checks whether to print the document.
    /// </summary>
    /// <param name="CustomerNo">The customer no.</param>
    /// <param name="DocumentType">The type.</param>
    /// <returns>True if to print, false otherwise.</returns>
    procedure CheckToPrintDocument(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"): Boolean
    var
        Customer: Record Customer;
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Result: Boolean;
        IsHandled: Boolean;
    begin
        if not Customer.Get(CustomerNo) then
            exit(false);

        case DocumentType of
            DocumentType::"Sales Invoice":
                begin
                    if Customer."BET FN Type Of Send Invoice" = '' then
                        exit(true); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Invoice") then
                        exit(false);
                end;
            DocumentType::"Sales Cr.Memo":
                begin
                    if Customer."BET FN Type Of Send Cr Memo" = '' then
                        exit(true); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
            else begin
                    IsHandled := false;
                    OnElseCheckToPrintDocument(CustomerNo, DocumentType, Result, IsHandled);
                    if IsHandled then
                        exit(Result);
                end;
        end;

        if not BETFNTypeofSendDocument.Letter then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Checks document in package.
    /// </summary>
    /// <param name="CustomerNo">The customer no.</param>
    /// <param name="DocumentType">The type.</param>
    /// <returns>True if document in package, false otherwise.</returns>
    procedure CheckDocumentInPackage(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"): Boolean
    var
        Customer: Record Customer;
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Result: Boolean;
        IsHandled: Boolean;
    begin
        if not Customer.Get(CustomerNo) then
            exit(false);

        case DocumentType of
            DocumentType::"Sales Invoice":
                begin
                    if Customer."BET FN Type Of Send Invoice" = '' then
                        exit(false);

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Invoice") then
                        exit(false);
                end;
            DocumentType::"Sales Cr.Memo":
                begin
                    if Customer."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
            else begin
                    IsHandled := false;
                    OnElseCheckDocumentInPackage(CustomerNo, DocumentType, Result, IsHandled);
                    if IsHandled then
                        exit(Result);
                end;
        end;

        if not BETFNTypeofSendDocument."In Package" then
            exit(false);

        exit(true);
    end;

    procedure CheckDocumentWithEDI(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"): Boolean
    var
        Customer: Record Customer;
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Result: Boolean;
        IsHandled: Boolean;
    begin
        if not Customer.Get(CustomerNo) then
            exit(false);

        case DocumentType of
            DocumentType::"Sales Invoice":
                begin
                    if Customer."BET FN Type Of Send Invoice" = '' then
                        exit(false); //wenn nichts drin steht, dann immer Drucken!!!s

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Invoice") then
                        exit(false);
                end;
            DocumentType::"Sales Cr.Memo":
                begin
                    if Customer."BET FN Type Of Send Cr Memo" = '' then
                        exit(false);

                    if not BETFNTypeofSendDocument.Get(Customer."BET FN Type Of Send Cr Memo") then
                        exit(false);
                end;
            else begin
                    IsHandled := false;
                    OnElseCheckDocumentWithEDI(CustomerNo, DocumentType, Result, IsHandled);
                    if IsHandled then
                        exit(Result);
                end;
        end;

        if not BETFNTypeofSendDocument.EDI then
            exit(false);

        exit(true);
    end;

    [IntegrationEvent(false, false)]
    procedure OnElseCheckDocumentWithEDI(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckDocumentInPackage(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckToPrintDocument(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseSendEMailToCustomer(Customer: Record Customer; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;
}