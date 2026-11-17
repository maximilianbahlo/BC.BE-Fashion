/// <summary>
/// Codeunit BET FN DPD Ship. Lbl. EH (ID 5079269).
/// </summary>
codeunit 5079269 "BET FN DPD Ship. Lbl. EH"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#39187 Pending removal - Shipping Label Logic moved to Connector App (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Access = Public;
    Permissions = tabledata "BET FN Package Line" = r,
        tabledata "BET FN Package Line Archive" = r,
        tabledata "Country/Region" = r,
        tabledata "Item" = r,
        tabledata "Purchase Line" = r,
        tabledata "Sales Line" = r;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET SAL DPD Ship. Lbl T. H.", OnBeforeCheckTariffNo, '', false, false)]
    local procedure OnBeforeCheckTariffNo(var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var NoOfItems: Integer; var IsHandled: Boolean)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
        Item: Record Item;
        EmptyTariffNoErr: Label 'Tariff No. on Item must be filled for International shipment.';
    begin
        if not (BETSALShLabelBufHeader."Source Type" in [BETSALShLabelBufHeader."Source Type"::"BET FN Package Header", BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive"]) then
            exit;

        case BETSALShLabelBufHeader."Source Type" of

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header":
                begin
                    BETFNPackageLine.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLine.FindSet() then begin
                        NoOfItems := BETFNPackageLine.Count();
                        repeat
                            Item.Get(BETFNPackageLine."Item No."); //type = item
                            if Item."Tariff No." = '' then
                                Error(EmptyTariffNoErr);
                        until BETFNPackageLine.Next() = 0
                    end;
                end;

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive":
                begin
                    BETFNPackageLineArchive.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLineArchive.FindSet() then begin
                        NoOfItems := BETFNPackageLineArchive.Count();
                        repeat
                            Item.Get(BETFNPackageLineArchive."Item No.");
                            if Item."Tariff No." = '' then
                                Error(EmptyTariffNoErr);
                        until BETFNPackageLineArchive.Next() = 0
                    end;
                end;
        end;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"BET SAL DPD Ship. Lbl T. H.", OnBeforeAddInternationalAdditionalLines, '', false, false)]
    local procedure OnBeforeAddInternationalAdditionalLines(var TempBETSALShAgLblXMLBuf: Record "BET SAL Sh. Ag. Lbl. XML Buf." temporary; var BETSALShLabelBufHeader: Record "BET SAL Sh. Label Buf. Header" temporary; var BETSALShipLabelBufLine: Record "BET SAL Ship. Label Buf. Line" temporary; var BETSALXMLMgt: Codeunit "BET SAL XML Mgt."; var IsHandled: Boolean)
    var
        BETFNPackageLine: Record "BET FN Package Line";
        BETFNPackageLineArchive: Record "BET FN Package Line Archive";
        Item: Record Item;
        SalesLine: Record "Sales Line";
        PurchaseLine: Record "Purchase Line";
        CustomsAmountLine: Decimal;
        InnerIsHandled: Boolean;
    begin
        if not (BETSALShLabelBufHeader."Source Type" in [BETSALShLabelBufHeader."Source Type"::"BET FN Package Header", BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive"]) then
            exit;

        case BETSALShLabelBufHeader."Source Type" of

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header":
                begin
                    BETFNPackageLine.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLine.FindSet() then
                        repeat
                            Item.Get(BETFNPackageLine."Item No.");
                            BETSALXMLMgt.StartNode(TempBETSALShAgLblXMLBuf, 'additionalInvoiceLines');
                            BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsInvoicePosition', Format(BETFNPackageLine."Line No."));
                            BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'quantityItems', Format(BETFNPackageLine.Quantity)); //no of items in line

                            case BETFNPackageLine."Source Document" of
                                BETFNPackageLine."Source Document"::"Sales Order", BETFNPackageLine."Source Document"::"Sales Return Order":
                                    begin
                                        SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNPackageLine."Source Document".AsInteger()), BETFNPackageLine."Source No.", BETFNPackageLine."Source Line No.");
                                        CustomsAmountLine := SalesLine."Line Amount";
                                    end;
                                BETFNPackageLine."Source Document"::"Purchase Order":
                                    begin
                                        PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(BETFNPackageLine."Source Document".AsInteger()), BETFNPackageLine."Source No.", BETFNPackageLine."Source Line No.");
                                        CustomsAmountLine := PurchaseLine."Line Amount";
                                    end;
                            end;
                            InnerIsHandled := false;
                            OnBeforeFillAdditionalInvLinesFromItem(
                                TempBETSALShAgLblXMLBuf,
                                BETSALXMLMgt,
                                Item,
                                CustomsAmountLine,
                                InnerIsHandled
                                );
                            if not InnerIsHandled then
                                FillAdditionalInvLinesFromItem(
                                    TempBETSALShAgLblXMLBuf,
                                    BETSALXMLMgt,
                                    Item,
                                    CustomsAmountLine
                                    );

                            BETSALXMLMgt.EndNode(
                                TempBETSALShAgLblXMLBuf,
                                'additionalInvoiceLines'
                                );
                        until BETFNPackageLine.Next() = 0;
                end;

            BETSALShLabelBufHeader."Source Type"::"BET FN Package Header Archive":
                begin
                    BETFNPackageLineArchive.SetRange("Document No.", BETSALShipLabelBufLine."Package No.");
                    if BETFNPackageLineArchive.FindSet() then
                        repeat
                            Item.Get(BETFNPackageLineArchive."Item No.");
                            BETSALXMLMgt.StartNode(TempBETSALShAgLblXMLBuf, 'additionalInvoiceLines');
                            BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsInvoicePosition', Format(BETFNPackageLineArchive."Line No."));
                            BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'quantityItems', Format(BETFNPackageLineArchive.Quantity));

                            case BETFNPackageLineArchive."Source Document" of
                                BETFNPackageLineArchive."Source Document"::"Sales Order", BETFNPackageLineArchive."Source Document"::"Sales Return Order":
                                    begin
                                        SalesLine.Get(Enum::"Sales Document Type".FromInteger(BETFNPackageLineArchive."Source Document".AsInteger()), BETFNPackageLineArchive."Source No.", BETFNPackageLineArchive."Source Line No.");
                                        CustomsAmountLine := SalesLine."Line Amount";
                                    end;
                                BETFNPackageLineArchive."Source Document"::"Purchase Order":
                                    begin
                                        PurchaseLine.Get(Enum::"Purchase Document Type".FromInteger(BETFNPackageLineArchive."Source Document".AsInteger()), BETFNPackageLineArchive."Source No.", BETFNPackageLineArchive."Source Line No.");
                                        CustomsAmountLine := PurchaseLine."Line Amount";
                                    end;
                            end;
                            InnerIsHandled := false;
                            OnBeforeFillAdditionalInvLinesFromItem(
                                TempBETSALShAgLblXMLBuf,
                                BETSALXMLMgt,
                                Item,
                                CustomsAmountLine,
                                InnerIsHandled
                                );
                            if not InnerIsHandled then
                                FillAdditionalInvLinesFromItem(
                                    TempBETSALShAgLblXMLBuf,
                                    BETSALXMLMgt,
                                    Item,
                                    CustomsAmountLine
                                    );

                            BETSALXMLMgt.EndNode(
                                TempBETSALShAgLblXMLBuf,
                                'additionalInvoiceLines'
                                );
                        until BETFNPackageLineArchive.Next() = 0;
                end;
        end;
        IsHandled := true;
    end;

    local procedure FillAdditionalInvLinesFromItem(var TempBETSALShAgLblXMLBuf: Record "BET SAL Sh. Ag. Lbl. XML Buf." temporary; var BETSALXMLMgt: Codeunit "BET SAL XML Mgt."; var Item: Record Item; CustomsAmountLine: Decimal)
    var
        CountryRegion: Record "Country/Region";
    begin
        BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsContent', Item.Description);
        BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsTarif', DelChr(Item."Tariff No.", '=', ' ')); //value from item!!!
        BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsAmountLine', Format(Round(CustomsAmountLine * 100, 1), 0, 9));
        CountryRegion.Get(Item."Country/Region of Origin Code");
        BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsOrigin', CountryRegion."ISO Numeric Code");
        BETSALXMLMgt.ValueNode(TempBETSALShAgLblXMLBuf, 'customsGrossWeight', Format(Round(Item."Gross Weight" * 100, 1), 0, 9));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFillAdditionalInvLinesFromItem(var TempBETSALShAgLblXMLBuf: Record "BET SAL Sh. Ag. Lbl. XML Buf." temporary; var BETSALXMLMgt: Codeunit "BET SAL XML Mgt."; var Item: Record Item; var CustomsAmountLine: Decimal; var IsHandled: Boolean)
    begin
    end;
}
