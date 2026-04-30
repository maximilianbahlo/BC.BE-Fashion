/// <summary>
/// Provides functionality for document sending.
/// 
/// Modules: [document-sending]
/// </summary>
codeunit 5079279 "BET FN Document Sending Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Type Of Send Document" = r,
                              tabledata "Customer" = r,
                              tabledata "Sales Cr.Memo Header" = rm,
                              tabledata "Sales Invoice Header" = rm;

    /// <summary>
    /// SetPrintedOnSalesInvoiceHeader.
    /// </summary>
    /// <param name="SalesInvoiceHeader">VAR Record "Sales Invoice Header".</param>
    procedure SetPrintedOnSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        if SalesInvoiceHeader."BET FN To Print" then
            SalesInvoiceHeader."BET FN Printed" := true;
    end;

    /// <summary>
    /// SetToPrintOnSalesInvoiceHeader.
    /// </summary>
    /// <param name="SalesInvoiceHeader">VAR Record "Sales Invoice Header".</param>
    procedure SetToPrintOnSalesInvoiceHeader(var SalesInvoiceHeader: Record "Sales Invoice Header")
    begin
        SalesInvoiceHeader."BET FN To Print" := CheckToPrintDocument(SalesInvoiceHeader."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Invoice");
    end;

    /// <summary>
    /// SetPrintedOnSalesCrMemoHeader.
    /// </summary>
    /// <param name="SalesCrMemoHeader">VAR Record "Sales Cr.Memo Header".</param>
    procedure SetPrintedOnSalesCrMemoHeader(var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        if SalesCrMemoHeader."BET FN To Print" then
            SalesCrMemoHeader."BET FN Printed" := true;
    end;

    /// <summary>
    /// SetToPrintOnSalesCrMemoHeader.
    /// </summary>
    /// <param name="SalesCrMemoHeader">VAR Record "Sales Cr.Memo Header".</param>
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
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        IsHandled: Boolean;
        Result: Boolean;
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
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        IsHandled: Boolean;
        Result: Boolean;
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

    /// <summary>
    /// CheckDocumentWithEDI.
    /// </summary>
    /// <param name="CustomerNo">Code[20].</param>
    /// <param name="DocumentType">Enum "BET FN Document Delivery Types".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckDocumentWithEDI(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"): Boolean
    var
        BETFNTypeofSendDocument: Record "BET FN Type Of Send Document";
        Customer: Record Customer;
        IsHandled: Boolean;
        Result: Boolean;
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
#pragma warning disable AL0432
                OnElseCheckDocumentWithEDI(CustomerNo, DocumentType, Result, IsHandled);
#pragma warning restore AL0432
                OnElseCheckDocument_WithEDI(CustomerNo, DocumentType, Result, IsHandled);
                if IsHandled then
                    exit(Result);
            end;
        end;

        if not BETFNTypeofSendDocument.EDI then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// OnElseCheckDocumentWithEDI.
    /// </summary>
    /// <param name="CustomerNo">Code[20].</param>
    /// <param name="DocumentType">Enum "BET FN Document Delivery Types".</param>
    /// <param name="Result">VAR Boolean.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    [Obsolete('#48404 Pending removal - Subscriber should be local (31.0)', '28.0')]
    [IntegrationEvent(false, false)]
    procedure OnElseCheckDocumentWithEDI(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckDocument_WithEDI(CustomerNo: Code[20]; DocumentType: Enum "BET FN Document Delivery Types"; var Result: Boolean; var IsHandled: Boolean)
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