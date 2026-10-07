/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079436 "BET FN Sales Get Shpt Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
        tabledata "Sales Header" = m,
        tabledata "Sales Line" = r,
        tabledata "Sales Shipment Header" = r,
        tabledata "Sales Shipment Line" = r;

    /// <summary>
    /// SetSalesShpLineFilters_FN.
    /// </summary>
    /// <param name="SalesShptLine">The sales shipment line record to apply the shipment-line filters to.</param>
    procedure SetSalesShpLineFilters_FN(var SalesShptLine: Record "Sales Shipment Line")
    begin
        // FN Filter & Key auf zu holenden Lieferzeilen setzen
        SalesShptLine.SetRange("Sell-to Customer No."); // Intentionally clear the Sell-to filter to override base filtering when fetching shipment lines.
        SalesShptLine.SetRange("BET FN Complete In Invoice", false);

        SalesShptLine.SetCurrentKey("Bill-to Customer No.", "Sell-to Customer No.", "Document No.", "Line No.", "Qty. Shipped Not Invoiced", "Authorized for Credit Card");
    end;

    /// <summary>
    /// ProcessOnBeforeTransferLineToSalesDoc.
    /// </summary>
    /// <param name="SalesShipmentHeader_PT">VAR Record "Sales Shipment Header".</param>
    /// <param name="SalesShipmentLine_PT">VAR Record "Sales Shipment Line".</param>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="TransferLine_P">VAR Boolean.</param>
    procedure ProcessOnBeforeTransferLineToSalesDoc(var SalesShipmentHeader_PT: Record "Sales Shipment Header"; var SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesHeader_PT: Record "Sales Header"; var TransferLine_P: Boolean)
    var
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeProcessOnBeforeTransferLineToSalesDoc_FN(SalesShipmentHeader_PT, SalesShipmentLine_PT, SalesHeader_PT, TransferLine_P, IsHandled);
        if IsHandled then
            exit;
        // FN-Funktionen vor Übernahme der Verkaufslieferzeilen in die Verkaufsrechnung. Ausgelagert aus CU 64.
        if IsEmptyInvoice_FN(SalesHeader_PT) then
            FillSalesHeaderInvFieldsFromSaleShpHeader_FN(SalesHeader_PT, SalesShipmentHeader_PT)
        else
            TransferLine_P := CheckSalesHeaderInFieldsWithSalesShpHeader_FN(1,
                                                                      SalesHeader_PT,
                                                                      SalesShipmentHeader_PT,
                                                                      TempSalesHeaderCreated_LTT);  // wird für Typ 1 nicht verwendet
    end;

    local procedure IsEmptyInvoice_FN(SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        exit(SalesLine_LT.IsEmpty());
    end;

    /// <summary>
    /// FillSalesHeaderInvFieldsFromSaleShpHeader_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="SalesShipmentHeader_PT">Record "Sales Shipment Header".</param>
    procedure FillSalesHeaderInvFieldsFromSaleShpHeader_FN(var SalesHeader_PT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header")
    begin
        // Aufruf  C64
        //         C5763 --> Wurde auskommentiert, da in C5763 immer die C64 aufgerufen wird
        SalesHeader_PT.TestField("Document Type", SalesHeader_PT."Document Type"::Invoice);
        SalesHeader_PT.TestField("No.");
        SalesHeader_PT.TestField("Sell-to Customer No.");
        SalesHeader_PT.TestField("Bill-to Customer No.");

        if SalesHeader_PT."Currency Code" <> SalesShipmentHeader_PT."Currency Code" then
            SalesHeader_PT.Validate("Currency Code", SalesShipmentHeader_PT."Currency Code");
        SalesHeader_PT.Validate("Payment Terms Code", SalesShipmentHeader_PT."Payment Terms Code");
        SalesHeader_PT.Validate("Payment Method Code", SalesShipmentHeader_PT."Payment Method Code");
        if SalesShipmentHeader_PT."BET FN Value Date Days" <> 0 then
            SalesHeader_PT.Validate("BET FN Value Date Days", SalesShipmentHeader_PT."BET FN Value Date Days");

        SalesHeader_PT.Validate("Shipping Agent Code", SalesShipmentHeader_PT."Shipping Agent Code");
        SalesHeader_PT.Validate("Shipping Agent Service Code", SalesShipmentHeader_PT."Shipping Agent Service Code");
        SalesHeader_PT."Shipment Method Code" := SalesShipmentHeader_PT."Shipment Method Code";
        if UpdateInvoiceHeaderWithFieldsFromShipment() then begin
            if (SalesShipmentHeader_PT."Ship-to Name" <> SalesHeader_PT."Ship-to Name") or
               (SalesShipmentHeader_PT."Ship-to Name 2" <> SalesHeader_PT."Ship-to Name 2") or
               (SalesShipmentHeader_PT."Ship-to Address" <> SalesHeader_PT."Ship-to Address") or
               (SalesShipmentHeader_PT."Ship-to Address 2" <> SalesHeader_PT."Ship-to Address 2") or
               (SalesShipmentHeader_PT."Ship-to City" <> SalesHeader_PT."Ship-to City") or
               (SalesShipmentHeader_PT."Ship-to Post Code" <> SalesHeader_PT."Ship-to Post Code") or
               (SalesShipmentHeader_PT."Ship-to County" <> SalesHeader_PT."Ship-to County") or
               (SalesShipmentHeader_PT."Ship-to Country/Region Code" <> SalesHeader_PT."Ship-to Country/Region Code")
            then begin
                SalesHeader_PT."Ship-to Code" := SalesShipmentHeader_PT."Ship-to Code";
                SalesHeader_PT."Ship-to Name" := SalesShipmentHeader_PT."Ship-to Name";
                SalesHeader_PT."Ship-to Name 2" := SalesShipmentHeader_PT."Ship-to Name 2";
                SalesHeader_PT."Ship-to Address" := SalesShipmentHeader_PT."Ship-to Address";
                SalesHeader_PT."Ship-to Address 2" := SalesShipmentHeader_PT."Ship-to Address 2";
                SalesHeader_PT."Ship-to City" := SalesShipmentHeader_PT."Ship-to City";
                SalesHeader_PT."Ship-to Post Code" := SalesShipmentHeader_PT."Ship-to Post Code";
                SalesHeader_PT.Validate("Ship-to County", SalesShipmentHeader_PT."Ship-to County");
                SalesHeader_PT.Validate("Ship-to Country/Region Code", SalesShipmentHeader_PT."Ship-to Country/Region Code");
            end;

            SalesHeader_PT."Bill-to Name" := SalesShipmentHeader_PT."Bill-to Name";
            SalesHeader_PT."Bill-to Name 2" := SalesShipmentHeader_PT."Bill-to Name 2";
            SalesHeader_PT."Bill-to Address" := SalesShipmentHeader_PT."Bill-to Address";
            SalesHeader_PT."Bill-to Address 2" := SalesShipmentHeader_PT."Bill-to Address 2";
            SalesHeader_PT."Bill-to City" := SalesShipmentHeader_PT."Bill-to City";
            SalesHeader_PT."Bill-to Contact" := SalesShipmentHeader_PT."Bill-to Contact";
            SalesHeader_PT."Bill-to Post Code" := SalesShipmentHeader_PT."Bill-to Post Code";
            SalesHeader_PT."Bill-to County" := SalesShipmentHeader_PT."Bill-to County";
            SalesHeader_PT."Bill-to Country/Region Code" := SalesShipmentHeader_PT."Bill-to Country/Region Code";

            SalesHeader_PT."Sell-to Customer Name" := SalesShipmentHeader_PT."Sell-to Customer Name";
            SalesHeader_PT."Sell-to Customer Name 2" := SalesShipmentHeader_PT."Sell-to Customer Name 2";
            SalesHeader_PT."Sell-to Address" := SalesShipmentHeader_PT."Sell-to Address";
            SalesHeader_PT."Sell-to Address 2" := SalesShipmentHeader_PT."Sell-to Address 2";
            SalesHeader_PT."Sell-to City" := SalesShipmentHeader_PT."Sell-to City";
            SalesHeader_PT."Sell-to Contact" := SalesShipmentHeader_PT."Sell-to Contact";
            SalesHeader_PT."Sell-to Post Code" := SalesShipmentHeader_PT."Sell-to Post Code";
            SalesHeader_PT."Sell-to County" := SalesShipmentHeader_PT."Sell-to County";
            SalesHeader_PT."Sell-to Country/Region Code" := SalesShipmentHeader_PT."Sell-to Country/Region Code";

            SalesHeader_PT."BET FN Agent No" := SalesShipmentHeader_PT."BET FN Agent No";
            SalesHeader_PT."Invoice Disc. Code" := SalesShipmentHeader_PT."Invoice Disc. Code";
            SalesHeader_PT."Invoice Discount Calculation" := SalesShipmentHeader_PT."BET FN Invoice Discount Calcu";
            SalesHeader_PT."Invoice Discount Value" := SalesShipmentHeader_PT."BET FN Invoice Discount Value";
            SalesHeader_PT."BET FN Order Season" := SalesShipmentHeader_PT."BET FN Order Season";
            SalesHeader_PT."BET FN Order Type Variable" := SalesShipmentHeader_PT."BET FN Order Type Variable";
            SalesHeader_PT."BET FN Freight Cost From Shop" := SalesShipmentHeader_PT."BET FN Freight Cost From Shop";
        end;

        if SalesHeader_PT."Gen. Bus. Posting Group" <> SalesShipmentHeader_PT."Gen. Bus. Posting Group" then
            SalesHeader_PT.Validate("Gen. Bus. Posting Group", SalesShipmentHeader_PT."Gen. Bus. Posting Group");
        if SalesHeader_PT."VAT Bus. Posting Group" <> SalesShipmentHeader_PT."VAT Bus. Posting Group" then
            SalesHeader_PT.Validate("VAT Bus. Posting Group", SalesShipmentHeader_PT."VAT Bus. Posting Group");
        if SalesHeader_PT."Customer Posting Group" <> SalesShipmentHeader_PT."Customer Posting Group" then
            SalesHeader_PT.Validate("Customer Posting Group", SalesShipmentHeader_PT."Customer Posting Group");

        OnFillSalesHeaderInvFieldsFromSaleShpHeader_FNBeforeModifySalesHeader(SalesHeader_PT, SalesShipmentHeader_PT);

        SalesHeader_PT.Validate("Document Date");
        SalesHeader_PT.Modify();
    end;

    /// <summary>
    /// CheckSalesHeaderInFieldsWithSalesShpHeader_FN.
    /// </summary>
    /// <param name="TypeOfCheck_P">Option "Filter",Compare.</param>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    /// <param name="SalesShipmentHeader_PT">Record "Sales Shipment Header".</param>
    /// <param name="SalesHeader_PTT">Temporary VAR Record "Sales Header".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckSalesHeaderInFieldsWithSalesShpHeader_FN(TypeOfCheck_P: Option "Filter",Compare; SalesHeader_PT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; var SalesHeader_PTT: Record "Sales Header" temporary): Boolean
    var
        TransferLine_L: Boolean;
        InvoiceDiscountDifferentErr: Label 'Invoice Discount different';
        TypeOfCheckNotImplementedErr: Label 'Type of check not implemented.';
        XDifferentErr: Label '%1 different', Comment = '%1';
        XOrYDifferentErr: Label '%1 or %2 different', Comment = '%1 %2';
        IsHandled: Boolean;
    begin
        // Aufruf C 64 oder C 5763
        // TypOfCheck_P
        //          0  Filter  --> Analog C5763 (USE SalesShipmentHeader_PT and SalesHeader_PTT)
        //          1  Compare --> Analog C64   (USE SalesShipmentHeader_PT and SalesHeader_PT)

        case TypeOfCheck_P of
            TypeOfCheck_P::Filter:
                begin
                    SalesHeader_PTT.Reset();
                    SalesHeader_PTT.SetRange("Document Type", SalesHeader_PTT."Document Type"::Invoice);
                    SalesHeader_PTT.SetRange("Bill-to Customer No.", SalesShipmentHeader_PT."Bill-to Customer No.");
                    SalesHeader_PTT.SetRange("Payment Terms Code", SalesShipmentHeader_PT."Payment Terms Code");
                    SalesHeader_PTT.SetRange("Payment Method Code", SalesShipmentHeader_PT."Payment Method Code");

                    SalesHeader_PTT.SetRange("BET FN Value Date Days", SalesShipmentHeader_PT."BET FN Value Date Days");
                    SalesHeader_PTT.SetRange("BET FN Value Date Date", SalesShipmentHeader_PT."BET FN Value Date Date");
                    SalesHeader_PTT.SetRange("Shipping Agent Code", SalesShipmentHeader_PT."Shipping Agent Code");
                    SalesHeader_PTT.SetRange("Shipping Agent Service Code", SalesShipmentHeader_PT."Shipping Agent Service Code");
                    SalesHeader_PTT.SetRange("Invoice Disc. Code", SalesShipmentHeader_PT."Invoice Disc. Code");
                    SalesHeader_PTT.SetRange("Invoice Discount Calculation", SalesShipmentHeader_PT."BET FN Invoice Discount Calcu");
                    SalesHeader_PTT.SetRange("Invoice Discount Value", SalesShipmentHeader_PT."BET FN Invoice Discount Value");
                    SalesHeader_PTT.SetRange("BET FN Order Season", SalesShipmentHeader_PT."BET FN Order Season");
                    SalesHeader_PTT.SetRange("BET FN Order Type Variable", SalesShipmentHeader_PT."BET FN Order Type Variable");
                    SalesHeader_PTT.SetRange("Currency Code", SalesShipmentHeader_PT."Currency Code");
                    SalesHeader_PTT.SetRange("BET FN Freight Cost From Shop", SalesShipmentHeader_PT."BET FN Freight Cost From Shop");
                    SalesHeader_PTT.SetRange("Gen. Bus. Posting Group", SalesShipmentHeader_PT."Gen. Bus. Posting Group");
                    SalesHeader_PTT.SetRange("VAT Bus. Posting Group", SalesShipmentHeader_PT."VAT Bus. Posting Group");
                    SalesHeader_PTT.SetRange("Customer Posting Group", SalesShipmentHeader_PT."Customer Posting Group");

                    OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNFilterSalesHeader(SalesHeader_PTT, SalesShipmentHeader_PT);

                    if not SalesHeader_PTT.FindFirst() then
                        exit(false);

                    exit(true);
                end;

            TypeOfCheck_P::Compare:
                begin
                    TransferLine_L := true;
                    OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNBeforeChecks(SalesHeader_PT, SalesShipmentHeader_PT, TransferLine_L, IsHandled);
                    if IsHandled then
                        exit(TransferLine_L);

                    if (SalesHeader_PT."Payment Terms Code" <> SalesShipmentHeader_PT."Payment Terms Code") or
                       (SalesHeader_PT."Payment Method Code" <> SalesShipmentHeader_PT."Payment Method Code") then begin
                        Message(XOrYDifferentErr, SalesHeader_PT.FieldCaption("Payment Terms Code"), SalesHeader_PT.FieldCaption("Payment Method Code"));
                        TransferLine_L := false;
                    end;
                    if (SalesHeader_PT."BET FN Value Date Days" <> SalesShipmentHeader_PT."BET FN Value Date Days") or
                       (SalesHeader_PT."BET FN Value Date Date" <> SalesShipmentHeader_PT."BET FN Value Date Date")
                    then begin
                        Message(XOrYDifferentErr, SalesHeader_PT.FieldCaption("BET FN Value Date Days"), SalesHeader_PT.FieldCaption("BET FN Value Date Date"));
                        TransferLine_L := false;
                    end;
                    if (SalesHeader_PT."Shipping Agent Code" <> SalesShipmentHeader_PT."Shipping Agent Code") or
                       (SalesHeader_PT."Shipping Agent Service Code" <> SalesShipmentHeader_PT."Shipping Agent Service Code")
                    then begin
                        Message(XOrYDifferentErr, SalesHeader_PT.FieldCaption("Shipping Agent Code"),
                          SalesHeader_PT.FieldCaption("Shipping Agent Service Code"));
                        TransferLine_L := false;
                    end;

                    if (SalesHeader_PT."Invoice Disc. Code" <> SalesShipmentHeader_PT."Invoice Disc. Code") or
                       (SalesHeader_PT."Invoice Discount Calculation" <> SalesShipmentHeader_PT."BET FN Invoice Discount Calcu") or
                       (SalesHeader_PT."Invoice Discount Value" <> SalesShipmentHeader_PT."BET FN Invoice Discount Value")
                    then begin
                        Message(InvoiceDiscountDifferentErr);
                        TransferLine_L := false;
                    end;

                    if (SalesHeader_PT."BET FN Order Season" <> SalesShipmentHeader_PT."BET FN Order Season") or
                       (SalesHeader_PT."BET FN Order Type Variable" <> SalesShipmentHeader_PT."BET FN Order Type Variable")
                    then begin
                        Message(XOrYDifferentErr, SalesHeader_PT.FieldCaption("BET FN Order Season"), SalesHeader_PT.FieldCaption("BET FN Order Type Variable"));
                        TransferLine_L := false;
                    end;

                    if SalesHeader_PT."BET FN Freight Cost From Shop" <> SalesShipmentHeader_PT."BET FN Freight Cost From Shop" then begin
                        Message(XDifferentErr, SalesHeader_PT.FieldCaption("BET FN Freight Cost From Shop"));
                        TransferLine_L := false;
                    end;

                    if SalesHeader_PT."Gen. Bus. Posting Group" <> SalesShipmentHeader_PT."Gen. Bus. Posting Group" then begin
                        Message(XDifferentErr, SalesHeader_PT.FieldCaption("Gen. Bus. Posting Group"));
                        TransferLine_L := false;
                    end;
                    if SalesHeader_PT."VAT Bus. Posting Group" <> SalesShipmentHeader_PT."VAT Bus. Posting Group" then begin
                        Message(XDifferentErr, SalesHeader_PT.FieldCaption("VAT Bus. Posting Group"));
                        TransferLine_L := false;
                    end;
                    if SalesHeader_PT."Customer Posting Group" <> SalesShipmentHeader_PT."Customer Posting Group" then begin
                        Message(XDifferentErr, SalesHeader_PT.FieldCaption("Customer Posting Group"));
                        TransferLine_L := false;
                    end;

                    OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNAfterChecks(SalesHeader_PT, SalesShipmentHeader_PT, TransferLine_L);

                    exit(TransferLine_L);

                end;
            else
                Error(TypeOfCheckNotImplementedErr);
        end;

        Error(TypeOfCheckNotImplementedErr);
    end;

    /// <summary>
    /// GetShipmentsByHeaders_FN.
    /// </summary>
    /// <param name="SalesHeader_PT">Record "Sales Header".</param>
    [Obsolete('AB#49900 Pending removal - Only called from obsoleted action "BET FN Get Sales Shipments" (#47492), replaced by standard functionality.', '28.4')]
    procedure GetShipmentsByHeaders_FN(SalesHeader_PT: Record "Sales Header")
    var
        SalesShipmentHeader_LT: Record "Sales Shipment Header";
        SalesShpmtLine_LT: Record "Sales Shipment Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        SalesGetShipment_LC: Codeunit "Sales-Get Shipment";
#pragma warning disable AL0432
        PostedSalesShipmentsSelection_LP: Page "BET FN Pstd Sales Shpts Selctn";
#pragma warning restore AL0432
        GetShipmentsLbl: Label 'Get Shipments';
        GetShipmentsQst: Label 'Get %1 Shipments?', Comment = '%1';
    begin
        // "Lieferscheine holen": Verkaufslieferungen auf Kopfebene in Verkaufsrechnung importieren.
        // nicht temporär da Filter etc. + markieren nicht immer zusammenspielt
        SalesHeader_PT.TestField("Document Type", SalesHeader_PT."Document Type"::Invoice);
        SalesHeader_PT.TestField("Bill-to Customer No.");
        Clear(SalesGetShipment_LC);
        SalesGetShipment_LC.SetSalesHeader(SalesHeader_PT);

        SalesShipmentHeader_LT.Reset();
        SalesShipmentHeader_LT.SetCurrentKey("Bill-to Customer No.", "Currency Code", "BET FN Shipped Not Invoiced");
        SalesShipmentHeader_LT.SetRange("Bill-to Customer No.", SalesHeader_PT."Bill-to Customer No.");
        SalesShipmentHeader_LT.SetRange("Currency Code", SalesHeader_PT."Currency Code");
        SalesShipmentHeader_LT.SetRange("BET FN Shipped Not Invoiced", true);
        SalesShipmentHeader_LT.SetRange("BET FN Not Complete In Invoice", true);

        PostedSalesShipmentsSelection_LP.SetTableView(SalesShipmentHeader_LT);
        PostedSalesShipmentsSelection_LP.LookupMode(true);
        if PostedSalesShipmentsSelection_LP.RunModal() = Action::LookupOK then begin
            PostedSalesShipmentsSelection_LP.GetSelectedRecords_FN(SalesShipmentHeader_LT);
            if SalesShipmentHeader_LT.FindSet() then begin
                if not ConfirmManagement.GetResponse(StrSubstNo(GetShipmentsQst, SalesShipmentHeader_LT.Count()), true) then
                    exit;

                DialogMgt_LC.OpenDialog(SalesShipmentHeader_LT.Count(), GetShipmentsLbl);
                repeat
                    SalesShpmtLine_LT.Reset();
                    SalesShpmtLine_LT.SetRange("Document No.", SalesShipmentHeader_LT."No.");
                    SalesShpmtLine_LT.SetRange("BET FN Complete In Invoice", false);
                    if not SalesShpmtLine_LT.IsEmpty() then
                        SalesGetShipment_LC.CreateInvLines(SalesShpmtLine_LT);
                    DialogMgt_LC.UpdateDialog(0);

                    Commit();  // Falls Bedingungen zur Übernahme nicht erfüllt sind, wird nicht komplett zurück gerollt.
                until SalesShipmentHeader_LT.Next() = 0;
                DialogMgt_LC.CloseDialog();
            end;
        end;
    end;

    local procedure UpdateInvoiceHeaderWithFieldsFromShipment(): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        exit(not BETFNFashionSetup."Skip update address on Sls Inv");

    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillSalesHeaderInvFieldsFromSaleShpHeader_FNBeforeModifySalesHeader(var SalesHeader_PT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNFilterSalesHeader(var SalesHeader_PTT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNAfterChecks(SalesHeader_PT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; var TransferLine_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessOnBeforeTransferLineToSalesDoc_FN(var SalesShipmentHeader_PT: Record "Sales Shipment Header"; var SalesShipmentLine_PT: Record "Sales Shipment Line"; var SalesHeader_PT: Record "Sales Header"; var TransferLine_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckSalesHeaderInFieldsWithSalesShpHeader_FNBeforeChecks(SalesHeader_PT: Record "Sales Header"; SalesShipmentHeader_PT: Record "Sales Shipment Header"; var TransferLine_L: Boolean; var IsHandled: Boolean)
    begin
    end;

}

