/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5079398 "BET FN Whse Post Shpt Flags"
{
    SingleInstance = true;

    procedure ClearBufferAndFlags()
    begin
        Clear(CreateInvoice);
        Clear(PrintDocuments);
        TempSalesHeaderInvoice.Reset();
        TempSalesHeaderInvoice.DeleteAll();
    end;

    procedure DeletePostedBuffers()
    begin
        TempPostedWhseShipmentHeader.Reset();
        TempPostedWhseShipmentHeader.DeleteAll();
        TempSalesInvoiceHeader.Reset();
        TempSalesInvoiceHeader.DeleteAll();
    end;

    procedure SetCreateInvoice(CreateInvoice_P: Boolean)
    begin
        CreateInvoice := CreateInvoice_P;
    end;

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

    procedure GetPrintDocuments(): Boolean
    begin
        exit(PrintDocuments);
    end;

    procedure SetExternalDocumentNo(ExternalDocumentNo_P: Code[35])
    begin
        ExternalDocumentNo := ExternalDocumentNo_P;
    end;

    procedure GetExternalDocumentNo(): Code[35]
    begin
        exit(ExternalDocumentNo);
    end;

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

    procedure GetSalesInvoiceToPost(var TempSalesHeaderInvoice_P: Record "Sales Header" temporary)
    begin
        TempSalesHeaderInvoice.Reset();
        if TempSalesHeaderInvoice.FindSet() then
            repeat
                TempSalesHeaderInvoice_P := TempSalesHeaderInvoice;
                TempSalesHeaderInvoice_P.Insert();
            until TempSalesHeaderInvoice.Next() = 0;
    end;

    procedure SetPostedWhseShipmentHeader(ShippingNo: Code[20])
    begin
        if not TempPostedWhseShipmentHeader.Get(ShippingNo) then begin
            TempPostedWhseShipmentHeader."No." := ShippingNo;
            TempPostedWhseShipmentHeader.Insert();
        end;
    end;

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