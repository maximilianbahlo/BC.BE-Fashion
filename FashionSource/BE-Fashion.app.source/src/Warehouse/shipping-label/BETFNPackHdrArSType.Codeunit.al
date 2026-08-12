codeunit 5079304 "BET FN Pack Hdr Ar S Type" implements "BET SAL Source Type Handler"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET FN Package Header Archive" = m,
        tabledata "Location" = r,
        tabledata "Posted Whse. Shipment Header" = r,
        tabledata "Posted Whse. Shipment Line" = r,
        tabledata "Return Shipment Header" = r,
        tabledata "Sales Shipment Header" = r,
        tabledata "Shipping Agent Services" = r,
        tabledata "Transfer Shipment Header" = r;

    procedure FillLabelDataFromRecord(var RecordVariant: Variant; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var ShippingAgentServices: Record "Shipping Agent Services"; var ShipmentDate: Date): Boolean
    var
        PackageHeaderArchive: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        BETSALShippingLabelMgt: Codeunit "BET SAL Shipping Label Mgt.";
    begin
        CheckPackageHeaderArchive(RecordVariant, PackageHeaderArchive);

        BETSALShLabelBufHeader.Reset();
        BETSALShLabelBufHeader.DeleteAll();

        BETSALShipLabelBufLine.Reset();
        BETSALShipLabelBufLine.DeleteAll();

        if not ShippingAgentServices.Get(PackageHeaderArchive."Shipping Agent Code", PackageHeaderArchive."Shipping Agent Service Code") then
            exit(false);

        ShipmentDate := PackageHeaderArchive."Shipment Date";

        Clear(BETSALShLabelBufHeader);
        BETSALShLabelBufHeader."Entry No." := 1;

        PostedWhseShipmentHeader.Get(PackageHeaderArchive."Posted Ship. No.");  // must exist
        OnBeforeUpdateBETSALShLabelBufHeader(PostedWhseShipmentHeader, PackageHeaderArchive, BETSALShLabelBufHeader);
        BETSALShippingLabelMgt.FillAddressFieldsFromLocationOrCompanyInformation(PostedWhseShipmentHeader."Location Code", BETSALShLabelBufHeader);

        BETSALShLabelBufHeader."Source Type" := BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive";
        BETSALShLabelBufHeader."Source No." := PackageHeaderArchive."No.";

        GetAddressDateFromWhseShpmtHeader(PostedWhseShipmentHeader, BETSALShLabelBufHeader);
        OnBeforeInsertBETSALShLabelBufHeader(PostedWhseShipmentHeader, PackageHeaderArchive, BETSALShLabelBufHeader);
        BETSALShLabelBufHeader.Insert();

        BETSALShippingLabelMgt.SetBufferLineFields(BETSALShipLabelBufLine, BETSALShLabelBufHeader, PackageHeaderArchive."No.", PackageHeaderArchive.Weight, '', '', '', '', 0, 0);

        OnAfterFillLabelDataFromRecord(BETSALShipLabelBufLine, BETSALShLabelBufHeader, PackageHeaderArchive);

        exit(true);
    end;

    procedure GetCODValues(var RecordVariant: Variant; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var CODAmount: Decimal; var CODCurrencyCode: Code[10]; var CODText: Text[100]; var CODBankAccountNo: Code[20]): Boolean
    var
        PackageHeaderArchive: Record "BET FN Package Header Archive";
        IsHandled: Boolean;
    begin
        CheckPackageHeaderArchive(RecordVariant, PackageHeaderArchive);

        IsHandled := false;

        OnCalcCODAmountFromPackageHeaderArchive(PackageHeaderArchive, BETSALShLabelBufHeader, CODAmount, CODCurrencyCode, CODText, CODBankAccountNo, IsHandled);

        if IsHandled then
            exit(true);

        CODAmount := 0;
        CODText := PackageHeaderArchive."No.";
        CODBankAccountNo := '';
        CODCurrencyCode := '';

        exit(false);
    end;

    procedure GetCustomDeclarationValues(var RecordVariant: Variant; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var ShipmentMethodCode: Code[10]; var CustomsDeclarationValue: Decimal): Boolean
    var
        PackageHeaderArchive: Record "BET FN Package Header Archive";
        PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header";
        IsHandled: Boolean;
    begin
        CheckPackageHeaderArchive(RecordVariant, PackageHeaderArchive);

        IsHandled := false;

        PostedWhseShipmentHeader.Get(PackageHeaderArchive."Posted Ship. No.");  // must exist
        ShipmentMethodCode := PostedWhseShipmentHeader."Shipment Method Code";

        OnCalcCustomsDeclarationAmountFromPackageHeaderArchive(PackageHeaderArchive, BETSALShLabelBufHeader, CustomsDeclarationValue, IsHandled);

        exit(IsHandled);
    end;
#pragma warning disable AA0150
    procedure CheckReturnLabelCreationBySourceType(var RecordVariant: Variant; var CreateReturnLabel: Boolean)
#pragma warning restore AA0150
    var
        PackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        CheckPackageHeaderArchive(RecordVariant, PackageHeaderArchive);
    end;

    procedure PackageTracking(var RecordVariant: Variant; var BETSALRequestLog: Record "BET SAL Request Log"; BETSALRequestShippingLabel: Record "BET SAL Request Shipping Label")
    var
        PackageHeaderArchive: Record "BET FN Package Header Archive";
    begin
        CheckPackageHeaderArchive(RecordVariant, PackageHeaderArchive);

        if not BETSALRequestLog."Return Label" and (BETSALRequestShippingLabel."Tracking ID" <> '') then begin
            PackageHeaderArchive."Tracking ID No." := BETSALRequestShippingLabel."Tracking ID";
            PackageHeaderArchive.Modify();

            RecordVariant := PackageHeaderArchive;   // Datensatz wurde geändert und muss aktuell an die aufrufende Funktion zurückkommen
        end;
    end;

    local procedure CheckPackageHeaderArchive(var RecordVariant: Variant; var PackageHeaderArchive: Record "BET FN Package Header Archive")
    var
        RecordRef: RecordRef;
        RecordVariantIsNotAValidRecordErr: Label 'The parameter RecordVariant does not contain a vaild Package Header Record.';
    begin
        if not RecordVariant.IsRecord() then
            Error(RecordVariantIsNotAValidRecordErr);

        RecordRef.GetTable(RecordVariant);

        if RecordRef.Number() <> Database::"BET FN Package Header Archive" then
            Error(RecordVariantIsNotAValidRecordErr);

        PackageHeaderArchive := RecordVariant;

        PackageHeaderArchive.TestField("No.");
        PackageHeaderArchive.TestField("Shipment No.");
    end;

    local procedure GetAddressDateFromWhseShpmtHeader(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var TempBETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    var
        Location: Record Location;
        PostedWhseShipmentLine: Record "Posted Whse. Shipment Line";
        ReturnShipmentHeader: Record "Return Shipment Header";
        SalesShipmentHeader: Record "Sales Shipment Header";
        TransferShipmentHeader: Record "Transfer Shipment Header";
        BETSALShippingLabelMgt: Codeunit "BET SAL Shipping Label Mgt.";
        InvalidSourceDocumentErr: Label 'The posted source document ''%1'' of posted warehouse shipment ''%2'' is invalid.', Comment = '%1 source type, %2 warehouse shipment no.';
        IsHandled: Boolean;
    begin
        OnBeforeGetAddressDateFromWhseShpmtHeader(PostedWhseShipmentHeader, TempBETSALShLabelBufHeader, IsHandled);
        if IsHandled then
            exit;
        PostedWhseShipmentHeader.TestField("No.");

        PostedWhseShipmentLine.Reset();
        PostedWhseShipmentLine.SetRange("No.", PostedWhseShipmentHeader."No.");
        PostedWhseShipmentLine.SetFilter("Posted Source No.", '<>%1', '');
        PostedWhseShipmentLine.FindFirst();  // must exist

        case PostedWhseShipmentLine."Posted Source Document" of
            PostedWhseShipmentLine."Posted Source Document"::"Posted Shipment":
                begin
                    SalesShipmentHeader.Get(PostedWhseShipmentLine."Posted Source No."); // must exist

                    TempBETSALShLabelBufHeader."To Name" := SalesShipmentHeader."Ship-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := SalesShipmentHeader."Ship-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := SalesShipmentHeader."Ship-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := SalesShipmentHeader."Ship-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := SalesShipmentHeader."Ship-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := SalesShipmentHeader."Ship-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := SalesShipmentHeader."Ship-to Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := SalesShipmentHeader."Ship-to County";
                    TempBETSALShLabelBufHeader."To Contact" := SalesShipmentHeader."Ship-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Customer, SalesShipmentHeader."Sell-to Customer No.", SalesShipmentHeader."Ship-to Code", TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");

                    //Set from address phone no if empty
                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Location, SalesShipmentHeader."Location Code", '', TempBETSALShLabelBufHeader."From Phone", TempBETSALShLabelBufHeader."From Fax. No.", TempBETSALShLabelBufHeader."From Email");
                end;

            PostedWhseShipmentLine."Posted Source Document"::"Posted Return Shipment":
                begin
                    ReturnShipmentHeader.Get(PostedWhseShipmentLine."Posted Source No."); // must exist

                    TempBETSALShLabelBufHeader."To Name" := ReturnShipmentHeader."Ship-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := ReturnShipmentHeader."Ship-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := ReturnShipmentHeader."Ship-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := ReturnShipmentHeader."Ship-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := ReturnShipmentHeader."Ship-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := ReturnShipmentHeader."Ship-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := ReturnShipmentHeader."Ship-to Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := ReturnShipmentHeader."Ship-to County";
                    TempBETSALShLabelBufHeader."To Contact" := ReturnShipmentHeader."Ship-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Vendor, ReturnShipmentHeader."Buy-from Vendor No.", ReturnShipmentHeader."Order Address Code", TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");
                end;

            PostedWhseShipmentLine."Posted Source Document"::"Posted Transfer Shipment":
                begin
                    TransferShipmentHeader.Get(PostedWhseShipmentLine."Posted Source No."); // must exist
                    TransferShipmentHeader.TestField("Transfer-to Code");

                    Location.Get(TransferShipmentHeader."Transfer-to Code");    // must exist                    

                    TempBETSALShLabelBufHeader."To Name" := TransferShipmentHeader."Transfer-to Name";
                    TempBETSALShLabelBufHeader."To Name 2" := TransferShipmentHeader."Transfer-to Name 2";
                    TempBETSALShLabelBufHeader."To Address" := TransferShipmentHeader."Transfer-to Address";
                    TempBETSALShLabelBufHeader."To Address 2" := TransferShipmentHeader."Transfer-to Address 2";
                    TempBETSALShLabelBufHeader."To City" := TransferShipmentHeader."Transfer-to City";
                    TempBETSALShLabelBufHeader."To Post Code" := TransferShipmentHeader."Transfer-to Post Code";
                    TempBETSALShLabelBufHeader."To Country/Region Code" := Location."Country/Region Code";
                    TempBETSALShLabelBufHeader."To County" := TransferShipmentHeader."Transfer-to County";
                    TempBETSALShLabelBufHeader."To Contact" := TransferShipmentHeader."Transfer-to Contact";

                    BETSALShippingLabelMgt.SetBufferHeaderToAdressPhoneNo(Database::Location, TransferShipmentHeader."Transfer-to Code", '', TempBETSALShLabelBufHeader."To Phone", TempBETSALShLabelBufHeader."To Fax. No.", TempBETSALShLabelBufHeader."To Email");
                end;

            else
                Error(InvalidSourceDocumentErr, PostedWhseShipmentLine."Posted Source Document", PostedWhseShipmentHeader."No.");
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcCODAmountFromPackageHeaderArchive(PackageHeaderArchive: Record "BET FN Package Header Archive"; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header"; var CODAmount: Decimal; var CODCurrencyCode: Code[10]; var CODText: Text[100]; var CODBankAccountNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcCustomsDeclarationAmountFromPackageHeaderArchive(PackageHeaderArchive: Record "BET FN Package Header Archive"; BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header"; var CustomsDeclarationAmount: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetAddressDateFromWhseShpmtHeader(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; var TempBETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFillLabelDataFromRecord(var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; PackageHeaderArchive: Record "BET FN Package Header Archive")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertBETSALShLabelBufHeader(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; PackageHeaderArchive: Record "BET FN Package Header Archive"; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateBETSALShLabelBufHeader(PostedWhseShipmentHeader: Record "Posted Whse. Shipment Header"; PackageHeaderArchive: Record "BET FN Package Header Archive"; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary)
    begin
    end;
}
