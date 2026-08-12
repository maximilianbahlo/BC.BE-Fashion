codeunit 5079308 "BET FN Pack Hdr Source Type" implements "BET SAL Source Type Handler"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = m,
        tabledata "Location" = r,
        tabledata "Purchase Header" = r,
        tabledata "Sales Header" = r,
        tabledata "Shipping Agent Services" = r,
        tabledata "Transfer Header" = r,
        tabledata "Warehouse Shipment Header" = r,
        tabledata "Warehouse Shipment Line" = r;

#pragma warning disable AA0150
    procedure CheckReturnLabelCreationBySourceType(var RecordVariant: Variant; var CreateReturnLabel: Boolean)
#pragma warning restore AA0150
    var
        PackageHeader: Record "BET FN Package Header";
    begin
        CheckPackageHeader(RecordVariant, PackageHeader);
    end;

    procedure FillLabelDataFromRecord(var RecordVariant: Variant; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var ShippingAgentServices: Record "Shipping Agent Services"; var ShipmentDate: Date): Boolean
    var
        PackageHeader: Record "BET FN Package Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETSALShippingLabelMgt: Codeunit "BET SAL Shipping Label Mgt.";
    begin
        CheckPackageHeader(RecordVariant, PackageHeader);

        BETSALShLabelBufHeader.Reset();
        BETSALShLabelBufHeader.DeleteAll();

        BETSALShipLabelBufLine.Reset();
        BETSALShipLabelBufLine.DeleteAll();

        if not ShippingAgentServices.Get(PackageHeader."Shipping Agent Code", PackageHeader."Shipping Agent Service Code") then
            exit(false);

        ShipmentDate := PackageHeader."Shipment Date";
        OnAfterSetShipmentDate(WarehouseShipmentHeader, PackageHeader, ShipmentDate);

        Clear(BETSALShLabelBufHeader);
        BETSALShLabelBufHeader."Entry No." := 1;

        WarehouseShipmentHeader.Get(PackageHeader."Shipment No.");  // must exist
        OnBeforeUpdateBETSALShLabelBufHeader(WarehouseShipmentHeader, PackageHeader, BETSALShLabelBufHeader);
        BETSALShippingLabelMgt.FillAddressFieldsFromLocationOrCompanyInformation(WarehouseShipmentHeader."Location Code", BETSALShLabelBufHeader);

        BETSALShLabelBufHeader."Source Type" := BETSALShLabelBufHeader."Source Type"::"BET FN Package Header";
        BETSALShLabelBufHeader."Source No." := PackageHeader."No.";

        GetAddressDateFromWhseShpmtHeader(WarehouseShipmentHeader, BETSALShLabelBufHeader);
        OnBeforeInsertBETSALShLabelBufHeader(WarehouseShipmentHeader, PackageHeader, BETSALShLabelBufHeader);
        BETSALShLabelBufHeader.Insert();

        BETSALShippingLabelMgt.SetBufferLineFields(BETSALShipLabelBufLine, BETSALShLabelBufHeader, PackageHeader."No.", PackageHeader.Weight, '', '', '', '', 0, 0);

        OnAfterFillLabelDataFromRecord(BETSALShipLabelBufLine, BETSALShLabelBufHeader, PackageHeader);

        exit(true);
    end;

    procedure GetCODValues(var RecordVariant: Variant; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var CODAmount: Decimal; var CODCurrencyCode: Code[10]; var CODText: Text[100]; var CODBankAccountNo: Code[20]): Boolean
    var
        PackageHeader: Record "BET FN Package Header";
        IsHandled: Boolean;
    begin
        CheckPackageHeader(RecordVariant, PackageHeader);

        IsHandled := false;

        OnCalcCODAmountFromPackageHeader(PackageHeader, BETSALShLabelBufHeader, CODAmount, CODCurrencyCode, CODText, CODBankAccountNo, IsHandled);

        if IsHandled then
            exit(true);

        CODAmount := 0;
        CODText := PackageHeader."No.";
        CODBankAccountNo := '';
        CODCurrencyCode := '';

        exit(false);
    end;

    procedure GetCustomDeclarationValues(var RecordVariant: Variant; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var ShipmentMethodCode: Code[10]; var CustomsDeclarationValue: Decimal): Boolean
    var
        PackageHeader: Record "BET FN Package Header";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        IsHandled: Boolean;
    begin
        CheckPackageHeader(RecordVariant, PackageHeader);

        IsHandled := false;

        WarehouseShipmentHeader.Get(PackageHeader."Shipment No.");  // must exist
        ShipmentMethodCode := WarehouseShipmentHeader."Shipment Method Code";

        OnCalcCustomsDeclarationAmountFromPackageHeader(PackageHeader, BETSALShLabelBufHeader, CustomsDeclarationValue, IsHandled);

        exit(IsHandled);
    end;

    procedure PackageTracking(var RecordVariant: Variant; var BETSALRequestLog: Record "BET SAL Request Log"; BETSALRequestShippingLabel: Record "BET SAL Request Shipping Label")
    var
        PackageHeader: Record "BET FN Package Header";
    begin
        CheckPackageHeader(RecordVariant, PackageHeader);

        if not BETSALRequestLog."Return Label" and (BETSALRequestShippingLabel."Tracking ID" <> '') then begin
            PackageHeader."Tracking ID No." := BETSALRequestShippingLabel."Tracking ID";
            PackageHeader.Modify();

            RecordVariant := PackageHeader;   // Datensatz wurde geändert und muss aktuell an die aufrufende Funktion zurückkommen
        end;

        OnAfterPackageTracking(PackageHeader, RecordVariant, BETSALRequestLog, BETSALRequestShippingLabel);
    end;

    local procedure CheckPackageHeader(var RecordVariant: Variant; var PackageHeader: Record "BET FN Package Header")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotAValidRecordErr: Label 'The parameter RecordVariant does not contain a vaild Package Header Record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotAValidRecordErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN Package Header" then
            Error(RecordVariantIsNotAValidRecordErr);

        PackageHeader := RecordVariant;

        PackageHeader.TestField("No.");
        PackageHeader.TestField("Shipment No.");
    end;

    local procedure GetAddressDateFromWhseShpmtHeader(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var TempBETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    var
        Location: Record Location;
        PurchaseHeader: Record "Purchase Header";
        SalesHeader: Record "Sales Header";
        TransferHeader: Record "Transfer Header";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        BETSALShippingLabelMgt: Codeunit "BET SAL Shipping Label Mgt.";
        IsHandled: Boolean;
        CreditMemoTxt: Label 'Credit Memo';
        InvalidDocumentTypeErr: Label 'The purchase header has document type ''%1'' but only ''%2'' and ''%3'' are allowed for shipping label creation.', Comment = '%1 current document type, %2 return order, %3 credit memo';
        InvalidSourceDocumentErr: Label 'The source document ''%1'' of warehouse shipment ''%2'' is invalid.', Comment = '%1 source type, %2 warehouse shipment no.';
        ReturnOrderTxt: Label 'Return Order';
    begin
        OnBeforeGetAddressDateFromWhseShpmtHeader(WarehouseShipmentHeader, TempBETSALShLabelBufHeader, IsHandled);
        if IsHandled then
            exit;
        WarehouseShipmentHeader.TestField("No.");

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("No.", WarehouseShipmentHeader."No.");
        WarehouseShipmentLine.SetFilter("Source No.", '<>%1', '');
        WarehouseShipmentLine.FindFirst();  // must exist

        case WarehouseShipmentLine."Source Document" of
            WarehouseShipmentLine."Source Document"::"Sales Order":
                begin
                    SalesHeader.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No."); // must exist

                    TempBETSALShLabelBufHeader."To Name" := SalesHeader."Ship-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := SalesHeader."Ship-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := SalesHeader."Ship-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := SalesHeader."Ship-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := SalesHeader."Ship-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := SalesHeader."Ship-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := SalesHeader."Ship-to Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := SalesHeader."Ship-to County";
                    TempBETSALShLabelBufHeader."To Contact" := SalesHeader."Ship-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Customer, SalesHeader."Sell-to Customer No.", SalesHeader."Ship-to Code", TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");

                    //Set from address phone no if empty
                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Location, SalesHeader."Location Code", '', TempBETSALShLabelBufHeader."From Phone", TempBETSALShLabelBufHeader."From Fax. No.", TempBETSALShLabelBufHeader."From Email");
                end;

            WarehouseShipmentLine."Source Document"::"Purchase Return Order":
                begin
                    PurchaseHeader.Get(WarehouseShipmentLine."Source Subtype", WarehouseShipmentLine."Source No."); // must exist

                    if not PurchaseHeader.IsCreditDocType() then
                        Error(InvalidDocumentTypeErr, PurchaseHeader."Document Type", ReturnOrderTxt, CreditMemoTxt);

                    TempBETSALShLabelBufHeader."To Name" := PurchaseHeader."Ship-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := PurchaseHeader."Ship-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := PurchaseHeader."Ship-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := PurchaseHeader."Ship-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := PurchaseHeader."Ship-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := PurchaseHeader."Ship-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := PurchaseHeader."Ship-to Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := PurchaseHeader."Ship-to County";
                    TempBETSALShLabelBufHeader."To Contact" := PurchaseHeader."Ship-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Vendor, PurchaseHeader."Buy-from Vendor No.", PurchaseHeader."Order Address Code", TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");
                end;

            WarehouseShipmentLine."Source Document"::"Outbound Transfer":
                begin
                    TransferHeader.Get(WarehouseShipmentLine."Source No."); // must exist
                    TransferHeader.TestField("Transfer-to Code");

                    Location.Get(TransferHeader."Transfer-to Code");    // must exist

                    TempBETSALShLabelBufHeader."To Name" := TransferHeader."Transfer-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := TransferHeader."Transfer-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := TransferHeader."Transfer-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := TransferHeader."Transfer-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := TransferHeader."Transfer-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := TransferHeader."Transfer-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := Location."Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := TransferHeader."Transfer-to County";
                    TempBETSALShLabelBufHeader."To Contact" := TransferHeader."Transfer-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Location, TransferHeader."Transfer-to Code", '', TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");
                end;

            else
                Error(InvalidSourceDocumentErr, WarehouseShipmentLine."Source Document", WarehouseShipmentHeader."No.");
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetAddressDateFromWhseShpmtHeader(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var TempBETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcCODAmountFromPackageHeader(PackageHeader: Record "BET FN Package Header"; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header"; var CODAmount: Decimal; var CODCurrencyCode: Code[10]; var CODText: Text[100]; var CODBankAccountNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcCustomsDeclarationAmountFromPackageHeader(PackageHeader: Record "BET FN Package Header"; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header"; var CustomsDeclarationAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPackageTracking(var PackageHeader: Record "BET FN Package Header"; var RecordVariant: Variant; var BETSALRequestLog: Record "BET SAL Request Log"; BETSALRequestShippingLabel: Record "BET SAL Request Shipping Label")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateBETSALShLabelBufHeader(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PackageHeader: Record "BET FN Package Header"; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBETSALShLabelBufHeader(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PackageHeader: Record "BET FN Package Header"; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillLabelDataFromRecord(var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; PackageHeader: Record "BET FN Package Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetShipmentDate(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var PackageHeader: Record "BET FN Package Header"; var ShipmentDate: Date)
    begin
    end;

}
