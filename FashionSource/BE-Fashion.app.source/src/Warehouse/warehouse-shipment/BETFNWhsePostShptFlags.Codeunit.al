/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5079398 "BET FN Whse Post Shpt Flags"
{
    SingleInstance = true;
    Access = Public;
    Permissions = tabledata "Posted Whse. Shipment Header" = rid,
                      tabledata "Sales Header" = rid,
                      tabledata "Sales Invoice Header" = rid;

    /// <summary>
    /// ClearBufferAndFlags.
    /// </summary>
    procedure ClearBufferAndFlags()
    begin
        Clear(CreateInvoice);
        Clear(PrintDocuments);
        TempSalesHeaderInvoice.Reset();
        TempSalesHeaderInvoice.DeleteAll();
    end;

    /// <summary>
    /// DeletePostedBuffers.
    /// </summary>
    procedure DeletePostedBuffers()
    begin
        TempPostedWhseShipmentHeader.Reset();
        TempPostedWhseShipmentHeader.DeleteAll();
        TempSalesInvoiceHeader.Reset();
        TempSalesInvoiceHeader.DeleteAll();
    end;

    /// <summary>
    /// SetCreateInvoice.
    /// </summary>
    /// <param name="CreateInvoice_P">Boolean.</param>
    procedure SetCreateInvoice(CreateInvoice_P: Boolean)
    begin
        CreateInvoice := CreateInvoice_P;
    end;

    /// <summary>
    /// GetCreateInvoice.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetCreateInvoice(): Boolean
    begin
        exit(CreateInvoice);
    end;

    /// <summary>
    /// Use this function to print the warehouse shipment and sale invoices in batch, after all database transactions
    /// Cronus is printing in between the posting process.
    /// </summary>
    /// <param name="PrintDocuments_P"></param>
    procedure SetPrintDocuments(PrintDocuments_P: Boolean)
    begin
        PrintDocuments := PrintDocuments_P;
    end;

    /// <summary>
    /// GetPrintDocuments.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetPrintDocuments(): Boolean
    begin
        exit(PrintDocuments);
    end;

    /// <summary>
    /// SetExternalDocumentNo.
    /// </summary>
    /// <param name="ExternalDocumentNo_P">Code[35].</param>
    procedure SetExternalDocumentNo(ExternalDocumentNo_P: Code[35])
    begin
        ExternalDocumentNo := ExternalDocumentNo_P;
    end;

    /// <summary>
    /// GetExternalDocumentNo.
    /// </summary>
    /// <returns>Return value of type Code[35].</returns>
    procedure GetExternalDocumentNo(): Code[35]
    begin
        exit(ExternalDocumentNo);
    end;

    /// <summary>
    /// SetSalesInvoiceToPost.
    /// </summary>
    /// <param name="TempSalesHeaderCreated">Temporary Record "Sales Header".</param>
    [Obsolete('Use internal procedure SetTempSalesInvoiceToPost instead. Because it has a var parameter', '27.4')]
    procedure SetSalesInvoiceToPost(TempSalesHeaderCreated: Record "Sales Header" temporary)
    var
        BETFNDocumentSendingMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        // If the invoice is in the package, then post the invoice immediately
        TempSalesHeaderCreated.Reset();
        if TempSalesHeaderCreated.FindSet() then
            repeat
                if BETFNDocumentSendingMgt.CheckDocumentInPackage(TempSalesHeaderCreated."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Invoice") then begin
                    TempSalesHeaderInvoice.Init();
                    TempSalesHeaderInvoice.TransferFields(TempSalesHeaderCreated);
                    TempSalesHeaderInvoice.Insert();
                end;
            until TempSalesHeaderCreated.Next() = 0;
    end;

    internal procedure SetTempSalesInvoiceToPost(var TempSalesHeaderCreated: Record "Sales Header" temporary)
    var
        BETFNDocumentSendingMgt: Codeunit "BET FN Document Sending Mgt";
    begin
        // If the invoice is in the package, then post the invoice immediately
        TempSalesHeaderCreated.Reset();
        if TempSalesHeaderCreated.FindSet() then
            repeat
                if BETFNDocumentSendingMgt.CheckDocumentInPackage(TempSalesHeaderCreated."Bill-to Customer No.", Enum::"BET FN Document Delivery Types"::"Sales Invoice") then begin
                    TempSalesHeaderInvoice.Init();
                    TempSalesHeaderInvoice.TransferFields(TempSalesHeaderCreated);
                    TempSalesHeaderInvoice.Insert();
                end;
            until TempSalesHeaderCreated.Next() = 0;
    end;

    /// <summary>
    /// GetSalesInvoiceToPost.
    /// </summary>
    /// <param name="TempSalesHeaderInvoice_P">Temporary VAR Record "Sales Header".</param>
    procedure GetSalesInvoiceToPost(var TempSalesHeaderInvoice_P: Record "Sales Header" temporary)
    begin
        TempSalesHeaderInvoice.Reset();
        if TempSalesHeaderInvoice.FindSet() then
            repeat
                TempSalesHeaderInvoice_P := TempSalesHeaderInvoice;
                TempSalesHeaderInvoice_P.Insert();
            until TempSalesHeaderInvoice.Next() = 0;
    end;

    /// <summary>
    /// SetPostedWhseShipmentHeader.
    /// </summary>
    /// <param name="ShippingNo">Code[20].</param>
    procedure SetPostedWhseShipmentHeader(ShippingNo: Code[20])
    begin
        if not TempPostedWhseShipmentHeader.Get(ShippingNo) then begin
            TempPostedWhseShipmentHeader."No." := ShippingNo;
            TempPostedWhseShipmentHeader.Insert();
        end;
    end;

    /// <summary>
    /// SetSalesInvoiceHeader.
    /// </summary>
    /// <param name="LastPostingNo">Code[20].</param>
    procedure SetSalesInvoiceHeader(LastPostingNo: Code[20])
    begin
        if not TempSalesInvoiceHeader.Get(LastPostingNo) then begin
            TempSalesInvoiceHeader."No." := LastPostingNo;
            TempSalesInvoiceHeader.Insert();
        end;
    end;

    var
        TempSalesHeaderInvoice: Record "Sales Header" temporary;
        TempPostedWhseShipmentHeader: Record "Posted Whse. Shipment Header" temporary;
        TempSalesInvoiceHeader: Record "Sales Invoice Header" temporary;
        ExternalDocumentNo: Code[35];
        CreateInvoice: Boolean;
        PrintDocuments: Boolean;
}