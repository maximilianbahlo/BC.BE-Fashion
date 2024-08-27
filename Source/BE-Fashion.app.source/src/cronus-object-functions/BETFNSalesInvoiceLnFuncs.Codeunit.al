/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232542 "BET FN Sales Invoice Ln Funcs"
{


    /// <summary>
    /// DeletePstdDocCommissionLines_FN.
    /// </summary>
    /// <param name="SalesInvoiceLine_PT">Record "Sales Invoice Line".</param>
    procedure DeletePstdDocCommissionLines_FN(SalesInvoiceLine_PT: Record "Sales Invoice Line")
    var
        PostedDocCommissionLine_LT: Record "BET FN Posted Document Comm Ln";
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB113
        // [commission]
        PostedDocCommissionLine_LT.Reset();
        PostedDocCommissionLine_LT.SetRange("Posted Document No.", SalesInvoiceLine_PT."Document No.");
        PostedDocCommissionLine_LT.SetRange("Posted Document Line No.", SalesInvoiceLine_PT."Line No.");
        if not PostedDocCommissionLine_LT.IsEmpty() then
            PostedDocCommissionLine_LT.DeleteAll();
    end;

    /// <summary>
    /// FillShipmentNo.
    /// </summary>
    /// <param name="SalesInvoiceLine_PT">Record "Sales Invoice Line".</param>
    /// <param name="SalesInvoiceHeader_PT">Record "Sales Invoice Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillShipmentNo(SalesInvoiceLine_PT: Record "Sales Invoice Line"; SalesInvoiceHeader_PT: Record "Sales Invoice Header"; SalesLine_PT: Record "Sales Line")
    begin
        // beterna KWE 05.08.2019
        // Übernommen aus TAB113 InitFromSalesLine()
        // Lieferungsnr. füllen wenn Artikel in Rechnung eingetragen u. nicht Lief.zeilen holen...
        // [intercompany] (wg. Sachkontenrechnung)
        if (SalesInvoiceLine_PT."Shipment No." = '') and
           (SalesInvoiceLine_PT."Shipment Line No." = 0) and
           (SalesLine_PT."Return Receipt No." = '') and
           (SalesLine_PT.Type = SalesLine_PT.Type::Item) and
           (SalesLine_PT."Qty. to Invoice" <> 0) // BEDAV USC 22.07.15
        then begin
            //  "Shipment No." := SalesShptLine."Document No.";  // BEDAV CLI 20.11.15 Testing
            //  "Shipment Line No." := SalesShptLine."Line No.";  // BEDAV CLI 20.11.15 Testing
            SalesInvoiceLine_PT."Shipment No." := SalesLine_PT."Shipment No.";
            SalesInvoiceLine_PT."Shipment Line No." := SalesLine_PT."Shipment Line No.";
        end;
    end;
}

