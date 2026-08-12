/// <summary>
/// Codeunit BET FN DHL Ship. Lbl. EH (ID 5407663).
/// </summary>
codeunit 5407663 "BET FN DHL Ship. Lbl. EH"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET FN Package Line" = r,
        tabledata "BET FN Package Line Archive" = r,
        tabledata "Country/Region" = r,
        tabledata "General Ledger Setup" = r,
        tabledata "Item" = r,
        tabledata "Purchase Line" = r,
        tabledata "Sales Line" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET SAL DHL Ship. Lbl T. H.", OnBeforeAddAdditionalLinesInternationalShipment, '', false, false)]
    local procedure OnBeforeAddAdditionalLinesInternationalShipment(var Shipment: JsonObject; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header"; var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line"; BETSALDHLShippingSetup: Record "BET SAL DHL Shipping Setup"; var IsHandled: Boolean)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Item: Record Item;
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        Customs: JsonObject;
        CommodityItems: JsonArray;
        PostalCharges: JsonObject;
        CurrencyCode: Code[10];
        CustomsAmountLine: Decimal;
        ExportDescReqErr: Label 'Export Description is required when Export Type is OTHER.';
        EmptyTariffNoErr: Label 'Tariff No. on Item must be filled for International shipment.';
        UnsupportedSourceDocErr: Label 'Source Document %1 is not supported for DHL customs declaration.', Comment = '%1 = Source Document value';
        InnerIsHandled: Boolean;
    begin
        case BETSALShLabelBufHeader."Source Type" of

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header":
                begin
                    GeneralLedgerSetup.Get();
                    CurrencyCode := GeneralLedgerSetup."LCY Code";

                    // exportType (required) - from Setup
                    if BETSALDHLShippingSetup."Export Type" <> BETSALDHLShippingSetup."Export Type"::" " then
                        Customs.Add('exportType', Format(BETSALDHLShippingSetup."Export Type"))
                    else
                        Customs.Add('exportType', 'COMMERCIAL_GOODS');

                    // exportDescription (mandatory if exportType is 'OTHER')
                    if BETSALDHLShippingSetup."Export Type" = BETSALDHLShippingSetup."Export Type"::OTHER then
                        if BETSALDHLShippingSetup."Export Description" = '' then
                            Error(ExportDescReqErr);
                    if BETSALDHLShippingSetup."Export Description" <> '' then
                        Customs.Add('exportDescription', BETSALDHLShippingSetup."Export Description");

                    // invoiceNo (optional)
                    if BETSALShLabelBufHeader."Source No." <> '' then
                        Customs.Add('invoiceNo', BETSALShLabelBufHeader."Source No.");

                    // postalCharges (required since 1.1.2021 per UPU regulations)
                    PostalCharges.Add('currency', CurrencyCode);
                    PostalCharges.Add('value', BETSALShLabelBufHeader."DHL Postal Charges");
                    Customs.Add('postalCharges', PostalCharges);

                    // Build commodity items from package lines
                    BETFNPackageLine.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLine.FindSet() then
                        repeat
                            Item.Get(BETFNPackageLine."Item No.");
                            if Item."Tariff No." = '' then
                                Error(EmptyTariffNoErr);

                            case BETFNPackageLine."Source Document" of
                                BETFNPackageLine."Source Document"::"Sales Order",
                                BETFNPackageLine."Source Document"::"Sales Return Order":
                                    begin
                                        if BETFNPackageLine."Source Document" = BETFNPackageLine."Source Document"::"Sales Order" then
                                            SalesLine.Get("Sales Document Type"::Order, BETFNPackageLine."Source No.", BETFNPackageLine."Source Line No.")
                                        else
                                            SalesLine.Get("Sales Document Type"::"Return Order", BETFNPackageLine."Source No.", BETFNPackageLine."Source Line No.");
                                        CustomsAmountLine := SalesLine."Line Amount";
                                        if SalesLine."Currency Code" <> '' then
                                            CurrencyCode := SalesLine."Currency Code";
                                    end;
                                BETFNPackageLine."Source Document"::"Purchase Order":
                                    begin
                                        PurchaseLine.Get("Purchase Document Type"::Order, BETFNPackageLine."Source No.", BETFNPackageLine."Source Line No.");
                                        CustomsAmountLine := PurchaseLine."Line Amount";
                                        if PurchaseLine."Currency Code" <> '' then
                                            CurrencyCode := PurchaseLine."Currency Code";
                                    end;
                                else
                                    Error(UnsupportedSourceDocErr, BETFNPackageLine."Source Document");
                            end;

                            InnerIsHandled := false;
                            OnBeforeAddCommodityItemFromPackageLine(
                                CommodityItems,
                                Item,
                                CustomsAmountLine,
                                BETFNPackageLine.Quantity,
                                CurrencyCode,
                                InnerIsHandled
                                );
                            if not InnerIsHandled then
                                AddCommodityItem(
                                    CommodityItems,
                                    Item,
                                    CustomsAmountLine,
                                    BETFNPackageLine.Quantity,
                                    CurrencyCode
                                    );
                        until BETFNPackageLine.Next() = 0;

                    Customs.Add('items', CommodityItems);
                    Shipment.Add('customs', Customs);
                    IsHandled := true;
                end;

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive":
                begin
                    GeneralLedgerSetup.Get();
                    CurrencyCode := GeneralLedgerSetup."LCY Code";

                    // exportType (required) - from Setup
                    if BETSALDHLShippingSetup."Export Type" <> BETSALDHLShippingSetup."Export Type"::" " then
                        Customs.Add('exportType', Format(BETSALDHLShippingSetup."Export Type"))
                    else
                        Customs.Add('exportType', 'COMMERCIAL_GOODS');

                    // exportDescription (mandatory if exportType is 'OTHER')
                    if BETSALDHLShippingSetup."Export Type" = BETSALDHLShippingSetup."Export Type"::OTHER then
                        if BETSALDHLShippingSetup."Export Description" = '' then
                            Error(ExportDescReqErr);
                    if BETSALDHLShippingSetup."Export Description" <> '' then
                        Customs.Add('exportDescription', BETSALDHLShippingSetup."Export Description");

                    // invoiceNo (optional)
                    if BETSALShLabelBufHeader."Source No." <> '' then
                        Customs.Add('invoiceNo', BETSALShLabelBufHeader."Source No.");

                    // postalCharges (required since 1.1.2021 per UPU regulations)
                    PostalCharges.Add('currency', CurrencyCode);
                    PostalCharges.Add('value', BETSALShLabelBufHeader."DHL Postal Charges");
                    Customs.Add('postalCharges', PostalCharges);

                    // Build commodity items from package line archives
                    BETFNPackageLineArchive.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLineArchive.FindSet() then
                        repeat
                            Item.Get(BETFNPackageLineArchive."Item No.");
                            if Item."Tariff No." = '' then
                                Error(EmptyTariffNoErr);

                            case BETFNPackageLineArchive."Source Document" of
                                BETFNPackageLineArchive."Source Document"::"Sales Order",
                                BETFNPackageLineArchive."Source Document"::"Sales Return Order":
                                    begin
                                        if BETFNPackageLineArchive."Source Document" = BETFNPackageLineArchive."Source Document"::"Sales Order" then
                                            SalesLine.Get("Sales Document Type"::Order, BETFNPackageLineArchive."Source No.", BETFNPackageLineArchive."Source Line No.")
                                        else
                                            SalesLine.Get("Sales Document Type"::"Return Order", BETFNPackageLineArchive."Source No.", BETFNPackageLineArchive."Source Line No.");
                                        CustomsAmountLine := SalesLine."Line Amount";
                                        if SalesLine."Currency Code" <> '' then
                                            CurrencyCode := SalesLine."Currency Code";
                                    end;
                                BETFNPackageLineArchive."Source Document"::"Purchase Order":
                                    begin
                                        PurchaseLine.Get("Purchase Document Type"::Order, BETFNPackageLineArchive."Source No.", BETFNPackageLineArchive."Source Line No.");
                                        CustomsAmountLine := PurchaseLine."Line Amount";
                                        if PurchaseLine."Currency Code" <> '' then
                                            CurrencyCode := PurchaseLine."Currency Code";
                                    end;
                                else
                                    Error(UnsupportedSourceDocErr, BETFNPackageLineArchive."Source Document");
                            end;

                            InnerIsHandled := false;
                            OnBeforeAddCommodityItemFromPackageLine(
                                CommodityItems,
                                Item,
                                CustomsAmountLine,
                                BETFNPackageLineArchive.Quantity,
                                CurrencyCode,
                                InnerIsHandled
                                );
                            if not InnerIsHandled then
                                AddCommodityItem(
                                    CommodityItems,
                                    Item,
                                    CustomsAmountLine,
                                    BETFNPackageLineArchive.Quantity,
                                    CurrencyCode
                                    );
                        until BETFNPackageLineArchive.Next() = 0;

                    Customs.Add('items', CommodityItems);
                    Shipment.Add('customs', Customs);
                    IsHandled := true;
                end;
        end;
    end;

    local procedure AddCommodityItem(var CommodityItems: JsonArray; var Item: Record Item; LineAmount: Decimal; LineQuantity: Decimal; CurrencyCode: Code[10])
    var
        CountryRegion: Record "Country/Region";
        CommodityItem: JsonObject;
        ItemValue: JsonObject;
        ItemWeight: JsonObject;
    begin
        CommodityItem.Add('itemDescription', Item.Description);
        if Item."Country/Region of Origin Code" <> '' then begin
            CountryRegion.Get(Item."Country/Region of Origin Code");
            CommodityItem.Add('countryOfOrigin', CountryRegion."ISO Code");
        end;
        CommodityItem.Add('hsCode', DelChr(Item."Tariff No.", '=', ' '));
        CommodityItem.Add('packagedQuantity', LineQuantity);

        ItemWeight.Add('uom', 'kg');
        ItemWeight.Add('value', Item."Gross Weight");
        CommodityItem.Add('itemWeight', ItemWeight);

        ItemValue.Add('currency', CurrencyCode);
        ItemValue.Add('value', LineAmount);
        CommodityItem.Add('itemValue', ItemValue);

        CommodityItems.Add(CommodityItem);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAddCommodityItemFromPackageLine(var CommodityItems: JsonArray; var Item: Record Item; var CustomsAmountLine: Decimal; Quantity: Decimal; CurrencyCode: Code[10]; var IsHandled: Boolean)
    begin
    end;
}
