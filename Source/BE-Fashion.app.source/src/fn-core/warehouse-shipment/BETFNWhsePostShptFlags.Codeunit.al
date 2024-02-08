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

    procedure SetCreateInvoice(CreateInvoice_P: Boolean)
    begin
        CreateInvoice := CreateInvoice_P;
    end;

    procedure GetCreateInvoice(): Boolean
    begin
        exit(CreateInvoice);
    end;

    procedure SetPrintDocuments(PrintDocuments_P: Boolean)
    begin
        PrintDocuments := PrintDocuments_P;
    end;

    procedure GetPrintDocuments(): Boolean
    begin
        exit(PrintDocuments);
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

    var
        TempSalesHeaderInvoice: Record "Sales Header" temporary;
        CreateInvoice: Boolean;
        PrintDocuments: Boolean;
}