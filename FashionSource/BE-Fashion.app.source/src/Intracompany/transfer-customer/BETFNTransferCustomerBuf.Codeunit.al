/// <summary>
/// [transfer-customer]
/// Modules: 
/// </summary>
codeunit 5232620 "BET FN Transfer Customer Buf"
{
    SingleInstance = true;
    Access = Public;
    Permissions = tabledata "Purchase Header" = r,
                      tabledata "Sales Header" = r;


    var
        PostAsInvoicePurchHeader_GT: Record "Purchase Header";
        PostAsInvoiceSalesHeader_GT: Record "Sales Header";
        HeaderCreated_G: Boolean;
        InvoiceLineNo_G: Integer;

    procedure GetHeaderCreated(var HeaderCreated_P: Boolean): Boolean
    begin
        HeaderCreated_P := HeaderCreated_G;
    end;

    procedure GetPostAsInvoiceSalesHeader(var PostAsInvoiceSalesHeader_PT: Record "Sales Header")
    begin
        PostAsInvoiceSalesHeader_PT := PostAsInvoiceSalesHeader_GT;
    end;

    procedure GetPostAsInvoicePurchHeader(var PostAsInvoicePurchHeader_PT: Record "Purchase Header")
    begin
        PostAsInvoicePurchHeader_PT := PostAsInvoicePurchHeader_GT;
    end;

    procedure GetInvoiceLineNo(var InvoiceLineNo_P: Integer)
    begin
        InvoiceLineNo_P := InvoiceLineNo_G;
    end;

    procedure SetHeaderCreated(HeaderCreated_P: Boolean)
    begin
        HeaderCreated_G := HeaderCreated_P;
    end;

    procedure SetPostAsInvoiceSalesHeader(PostAsInvoiceSalesHeader_PT: Record "Sales Header")
    begin
        PostAsInvoiceSalesHeader_GT := PostAsInvoiceSalesHeader_PT;
    end;

    procedure SetPostAsInvoicePurchHeader(PostAsInvoicePurchHeader_PT: Record "Purchase Header")
    begin
        PostAsInvoicePurchHeader_GT := PostAsInvoicePurchHeader_PT;
    end;

    procedure SetInvoiceLineNo(InvoiceLineNo_P: Integer)
    begin
        InvoiceLineNo_G := InvoiceLineNo_P;
    end;

    procedure ClearBuffer()
    begin
        Clear(HeaderCreated_G);
        Clear(PostAsInvoiceSalesHeader_GT);
        Clear(PostAsInvoicePurchHeader_GT);
        Clear(InvoiceLineNo_G);
    end;
}

