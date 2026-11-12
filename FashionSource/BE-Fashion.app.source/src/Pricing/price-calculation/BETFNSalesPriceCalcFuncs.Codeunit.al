/// <summary>
/// [cronus-object-functions]
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5138715 "BET FN Sales Price Calc Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "Customer" = r,
        tabledata "Customer Price Group" = r,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Location" = r,
        tabledata "VAT Posting Setup" = r;

    /// <summary>
    /// GetSalesPrice_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="CustomerCode">Code[20].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariant">Record "Item Variant".</param>
    /// <param name="UOM">Code[10].</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="SeasonCode">Code[10].</param>
    /// <param name="CustomerPriceGroup">Code[10].</param>
    /// <param name="PriceDate">Date.</param>
    procedure GetSalesPrice_FN(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroup: Code[10]; PriceDate: Date)
    var
        IsHandled: Boolean;
    begin
        OnBeforeGetSalesPrice_FN(SalesLine, CustomerCode, ItemNo, ItemVariant, UOM, CurrencyCode, SeasonCode, CustomerPriceGroup, PriceDate, IsHandled);
        if IsHandled then
            exit;

        GetSalesPriceV16(SalesLine, CustomerCode, ItemNo, ItemVariant, UOM, CurrencyCode, SeasonCode, CustomerPriceGroup, PriceDate)
    end;

    #region v16

    /// <summary>
    /// Ermittlung des aktuellen Verkaufspreises für übergebene Parameter.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariantCode">Code[10].</param>
    /// <param name="UOM">Code[10].</param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="CustomerPriceGroupCode"></param>
    /// <param name="PriceDate"></param>
    procedure GetSalesPriceV16(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date)
    var
        ItemVariant: Record "Item Variant";
    begin
        if ItemVariantCode <> '' then
            if not ItemVariant.Get(ItemNo, ItemVariantCode) then
                exit;

        GetSalesPriceV16(SalesLine, CustomerCode, ItemNo, ItemVariant, UOM, CurrencyCode, SeasonCode, CustomerPriceGroupCode, PriceDate);
    end;

    /// <summary>
    /// Ermittlung des aktuellen Verkaufspreises für übergebene Parameter.
    /// </summary>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="ItemVariantCode">Code[10].</param>
    /// <param name="UOM">Code[10].</param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="CustomerPriceGroupCode"></param>
    /// <param name="PriceDate"></param>
    /// <returns>Return value of type Decimal.</returns>
    procedure GetSalesPriceV16(CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date): Decimal
    var
        SalesLine: Record "Sales Line";
    begin
        GetSalesPriceV16(SalesLine, CustomerCode, ItemNo, ItemVariantCode, UOM, CurrencyCode, SeasonCode, CustomerPriceGroupCode, PriceDate);
        exit(SalesLine."Unit Price");
    end;

    /// <summary>
    /// Ermittlung des aktuellen Verkaufspreises für übergebene Parameter.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="UOM"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="CustomerPriceGroupCode"></param>
    /// <param name="PriceDate"></param>
    local procedure GetSalesPriceV16(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date)
    var
        SalesHeader: Record "Sales Header";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeGetSalesPriceV16(SalesLine, CustomerCode, ItemNo, ItemVariant, CurrencyCode, SeasonCode, CustomerPriceGroupCode, PriceDate, IsHandled);
        if IsHandled then
            exit;

        FillSalesLine(SalesLine, CustomerCode, ItemNo, ItemVariant.Code, UOM, ItemVariant."BET FN Size Run", ItemVariant."BET FN Size", ItemVariant."BET FN Colour", CurrencyCode, SeasonCode, CustomerPriceGroupCode, PriceDate);
        FillSalesHeader(SalesLine, SalesHeader);
        UpdateUnitPrice(SalesLine, SalesHeader);
    end;

    /// <summary>
    /// Assigns all parameters to the corresponding sales line fields
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo"></param>
    /// <param name="ItemVariantCode"></param>
    /// <param name="UOM"></param>
    /// <param name="SizeRunCode"></param>
    /// <param name="SizeCode"></param>
    /// <param name="ColourCode"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="CustomerPriceGroupCode"></param>
    /// <param name="PriceDate"></param>
    local procedure FillSalesLine(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; UOM: Code[10]; SizeRunCode: Code[20]; SizeCode: Code[10]; ColourCode: Code[35]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        Item: Record Item;
        VATPostingSetup: Record "VAT Posting Setup";
        IsHandled: Boolean;
    begin
        SalesLine."Sell-to Customer No." := CustomerCode;
        SalesLine."Customer Price Group" := CustomerPriceGroupCode;
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := ItemNo;
        SalesLine."Variant Code" := ItemVariantCode;
        SalesLine."BET FN Size Run" := CopyStr(SizeRunCode, 1, MaxStrLen(SalesLine."BET FN Size Run"));
        SalesLine."BET FN Size" := SizeCode;
        SalesLine."BET FN Colour" := ColourCode;
        SalesLine."BET FN Order Season" := SeasonCode;

        if BETFNColoursAssigned.Get(ItemNo, ColourCode) then
            SalesLine."BET FN Statistic Colour Code" := BETFNColoursAssigned."Statistic Colour Code";

        SalesLine."Shipment Date" := PriceDate;
        SalesLine."BET FN Order Date" := PriceDate;
        SalesLine."Currency Code" := CurrencyCode;
        SalesLine."Unit of Measure Code" := UOM;

        Item.Get(ItemNo);
        SalesLine."VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";

        if (SalesLine."Sell-to Customer No." <> '') and (Customer.Get(SalesLine."Sell-to Customer No.")) then
            // SalesHeader."Prices Including Tax" := Customer."Prices Including VAT";
            SalesLine."VAT Bus. Posting Group" := Customer."VAT Bus. Posting Group"
        else
            if SalesLine."Customer Price Group" <> '' then begin
                CustomerPriceGroup.Get(SalesLine."Customer Price Group");
                SalesLine."VAT Bus. Posting Group" := CustomerPriceGroup."VAT Bus. Posting Gr. (Price)";
            end;

        if VATPostingSetup.Get(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group") then begin
            SalesLine."VAT %" := VATPostingSetup."VAT %";

            IsHandled := false;
            OnFillSalesLineOnBeforeCheckVATCalcType(SalesLine, VATPostingSetup, IsHandled);
            if not IsHandled then
                case VATPostingSetup."VAT Calculation Type" of
                    VATPostingSetup."VAT Calculation Type"::"Reverse Charge VAT",
                       VATPostingSetup."VAT Calculation Type"::"Sales Tax":
                        SalesLine."VAT %" := 0; // set VAT % to 0 for these calculation types according to standard behavior
                    VATPostingSetup."VAT Calculation Type"::"Full VAT":
                        ; // nothing to do, VAT % is already set
                end;
        end;

        // über CopyValuesFromSalesLineToBuffer() werden die Felder gefüllt, die im Cronus aus dem Sales Header gefüllt werden (hier nicht vorhanden)
    end;

    /// <summary>
    /// Set "Prices Including VAT"-flag on sales header if necessary
    /// </summary>
    /// <param name="SalesLine">dummy sales line that is passed to price calculation</param>
    /// <param name="SalesHeader">dummy sales header that is passed to price calculation</param>
    local procedure FillSalesHeader(SalesLine: Record "Sales Line"; var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
    begin
        if (SalesLine."Sell-to Customer No." <> '') and Customer.Get(SalesLine."Sell-to Customer No.") then
            SalesHeader."Prices Including VAT" := Customer."Prices Including VAT"
        else
            if (SalesLine."Customer Price Group" <> '') and CustomerPriceGroup.Get(SalesLine."Customer Price Group") then
                SalesHeader."Prices Including VAT" := CustomerPriceGroup."Price Includes VAT";

        SalesHeader.Validate("Currency Code", SalesLine."Currency Code");
        SalesHeader."Order Date" := SalesLine."Shipment Date";
    end;

    /// <summary>
    /// Trigger price calculation on sales line.
    /// </summary>
    /// <param name="SalesLine">target sales line</param>
    /// <param name="SalesHeader">sales header used for price calculation</param>
    local procedure UpdateUnitPrice(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    var
        PriceCalculation: Interface "Price Calculation";
    begin
        SalesLine.GetPriceCalculationHandler(Enum::"Price Type"::Sale, SalesHeader, PriceCalculation);
        SalesLine.ApplyPrice(0, PriceCalculation);
    end;

    /// <summary>
    /// Brutto VK-Preis (MW) Ermittlung für übergebene Parameter.
    /// Aus COD7000 "Sales Price Calc. Mgt."
    /// </summary>
    /// <param name="SalesLineType"></param>
    /// <param name="SourceNo"></param>
    /// <param name="ItemVariantCode"></param>
    /// <param name="LocationCode"></param>
    /// <param name="UnitOfMeasureCode"></param>
    /// <param name="PriceDate"></param>
    /// <returns></returns>
    procedure GetGrossSalesPriceForLocation_FN(SalesLineType: Enum "Sales Line Type"; SourceNo: Code[20]; ItemVariantCode: Code[10]; LocationCode: Code[10]; UnitOfMeasureCode: Code[10]; PriceDate: Date): Decimal
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CustomerPriceGroup: Record "Customer Price Group";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SalesLine: Record "Sales Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        IsHandled: Boolean;
        Result: Decimal;
    begin
        if not (SalesLineType in [SalesLineType::Item]) then
            exit;

        if SourceNo = '' then
            exit;

        if PriceDate = 0D then
            PriceDate := WorkDate();

        case SalesLineType of
            SalesLineType::Item:
                begin
                    IsHandled := false;
                    Result := 0;

                    OnBeforeGetGrossSalesPriceForLocation_FN(SalesLineType, SourceNo, ItemVariantCode, LocationCode, UnitOfMeasureCode, PriceDate, Result, IsHandled);

                    if IsHandled then
                        exit(Result);

                    if ItemVariantCode = '' then begin
                        ItemVariant.Reset();
                        ItemVariant.SetRange("Item No.", SourceNo);
                        if not ItemVariant.IsEmpty() then  // --> KEIN Standardartikel
                            exit;
                    end;

                    if not ItemVariant.Get(SourceNo, ItemVariantCode) then
                        Clear(ItemVariant);

                    if not Location.Get(LocationCode) then
                        Clear(Location);

                    if not CustomerPriceGroup.Get(Location."BET FN Location Price Group") then begin
                        // fallback to fashion setup
                        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
                        if not (CustomerPriceGroup.Get(BETFNFashionSetup."Retail Price Group")) then
                            Clear(CustomerPriceGroup);
                    end;

                    // Es dürfen nur Preisgruppen mit der Währung "leer" verwendet werden, wegen der Brutto VK-Preis (MW) Ermittlung in EK-Beleg
                    CustomerPriceGroup.TestField("BET FN Currency Code", '');

                    Clear(SalesLine);
                    BETFNSalesPriceCalcFuncs.GetSalesPrice_FN(SalesLine, '', SourceNo, ItemVariant, UnitOfMeasureCode, CustomerPriceGroup."BET FN Currency Code", '', CustomerPriceGroup.Code, PriceDate);
                    Result := SalesLine."Unit Price";
                    OnAfterGetGrossSalesPriceForLocation_OnBeforeExit(SalesLine, LocationCode, Result);
                    exit(Result);
                end;
        end;
    end;
    #endregion v16

    #region salespricecalc_eh

    /// <summary>
    /// Set "whole discount" and skip discount finding.
    /// </summary>
    /// <param name="TempPriceListLine">current temp price list line</param>
    /// <param name="CurrLineWithPrice">current sales line</param>
    /// <returns>true if discount from header is used.</returns>
    procedure SetWholeDiscountOnSalesLineV16(TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface "Line With Price"): Boolean
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        Header: Variant;
        Line: Variant;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeSetWholeDiscount(TempPriceListLine, CurrLineWithPrice, IsHandled);
        if IsHandled then
            exit(true);

        if (CurrLineWithPrice.GetTableNo() = Database::"Sales Line") then begin
            CurrLineWithPrice.GetLine(Header, Line);
            SalesLine := Line;
            SalesHeader := Header;
            if (SalesHeader."BET FN Whole Discount Pctg" <> 0) and (SalesLine."BET FN Price From Sales Inv No" = '') then begin
                SalesLine."Line Discount %" := SalesHeader."BET FN Whole Discount Pctg";
                Line := SalesLine;
                CurrLineWithPrice.SetLine(Enum::"Price Type"::Sale, Line);
                OnBeforeSetWholeDiscountExit(TempPriceListLine, CurrLineWithPrice, SalesHeader, SalesLine, IsHandled);
                if not IsHandled then
                    exit(true);
            end;
        end;
        exit(false);
    end;

    #endregion salespricecalc_eh

    #region salesline_eh

    /// <summary>
    /// Get Gross Sales Price for Location.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">Record "Sales Line".</param>
    procedure CalcGrossSalesPriceForLocationCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if xSalesLine."Location Code" <> SalesLine."Location Code" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Unit of Measure Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for Shipment Date.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">Record "Sales Line".</param>
    procedure CalcGrossSalesPriceForShipmentDate(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if xSalesLine."Shipment Date" <> SalesLine."Shipment Date" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Unit of Measure Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for Variant Code.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">Record "Sales Line".</param>
    procedure CalcGrossSalesPriceForVariantCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if xSalesLine."Variant Code" <> SalesLine."Variant Code" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Unit of Measure Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for standard items without variants.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">Record "Sales Line".</param>
    procedure CalcGrossSalesPriceForItemNo(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if (xSalesLine."No." <> SalesLine."No.") and (SalesLine.Type = SalesLine.Type::Item) then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Unit of Measure Code", SalesLine."Shipment Date"))
    end;

    /// <summary>
    /// Get Gross Sales Price for standard items without variants.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">Record "Sales Line".</param>
    procedure CalcGrossSalesPriceForUnitOfMeasureCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if xSalesLine."Unit of Measure Code" <> SalesLine."Unit of Measure Code" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Unit of Measure Code", SalesLine."Shipment Date"))
    end;

    /// <summary>
    /// Execute price finding in sales order using shipment date.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="xSalesLine">VAR Record "Sales Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CalcUnitPriceOnChangedShipmentDate(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if SalesLine."Shipment Date" = xSalesLine."Shipment Date" then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Sales Price per Shipment Date" then
            SalesLine.UpdateUnitPrice(SalesLine.FieldNo("Shipment Date"));
    end;

    #endregion salesline_eh

    #region saleslineprice_eh

    /// <summary>
    /// Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums.
    /// </summary>
    /// <param name="DocumentDate"></param>
    /// <param name="SalesLine"></param>
    procedure FindSalesPriceWithShipmentDateV16(var DocumentDate: Date; SalesLine: Record "Sales Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // Wenn der VK-Preis per WA-Datum gefunden werden soll, wird im Price Calculation Buffer das Document Date überschrieben
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if (BETFNFashionSetup."Sales Price per Shipment Date") and (SalesLine."Shipment Date" <> 0D) then
            DocumentDate := SalesLine."Shipment Date";
    end;

    /// <summary>
    /// Fill "Suggested Retail Price" on sales line.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="PriceListLine">Record "Price List Line".</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    procedure SetSuggestedRetailPriceV16(var SalesLine: Record "Sales Line"; PriceListLine: Record "Price List Line"; AmountType: Enum "Price Amount Type")
    begin
        if (AmountType = AmountType::Price) then
            SalesLine."BET FN Suggested Retail Price" := PriceListLine."BET FN Suggested Retail Price";
    end;


    #endregion saleslineprice_eh

    #region itemjournallineprice_eh

    /// <summary>
    /// SetRetailCustomerPriceGroup.
    /// </summary>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <param name="PriceSourceList">VAR Codeunit "Price Source List".</param>
    procedure SetRetailCustomerPriceGroup(PriceType: Enum "Price Type"; var PriceSourceList: Codeunit "Price Source List")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        if PriceType <> PriceType::Sale then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Retail Price Group" <> '' then begin
            PriceSourceList.Add("Price Source Type"::"All Customers");
            PriceSourceList.Add("Price Source Type"::"Customer Price Group", BETFNFashionSetup."Retail Price Group");
        end;
    end;

    #endregion itemjournallineprice_eh

    #region salesorderprices

    /// <summary>
    /// Runs the price finding again for every sales line in the filter and updates "Unit Price" and "Line Discount %".
    /// Used by the action "Get Prices for Selected Lines" on the sales order subpage.
    /// </summary>
    /// <param name="SelectedSalesLine">Sales lines with the selection filter of the page applied.</param>
    procedure UpdatePricesForSelectedSalesLines(var SelectedSalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        SkippedLines: Integer;
        UpdatedLines: Integer;
        PricesUpdatedMsg: Label 'Prices were updated for %1 line(s).\Skipped lines: %2', Comment = '%1 = number of updated lines, %2 = number of skipped lines';
        UpdatePricesQst: Label 'Do you want to get the current prices for %1 selected line(s)?', Comment = '%1 = number of selected lines';
    begin
        if not SelectedSalesLine.FindSet() then
            exit;

        SalesHeader.Get(SelectedSalesLine."Document Type", SelectedSalesLine."Document No.");
        SalesHeader.TestStatusOpen();

        if GuiAllowed() then
            if not ConfirmManagement.GetResponse(StrSubstNo(UpdatePricesQst, SelectedSalesLine.Count()), true) then
                exit;

        repeat
            SalesLine := SelectedSalesLine;
            if IsPriceUpdateApplicable(SalesLine) then begin
                RefreshPriceOnSalesLine(SalesLine);
                SalesLine.Modify(true);
                UpdatedLines += 1;
            end else
                SkippedLines += 1;
        until SelectedSalesLine.Next() = 0;

        if GuiAllowed() then
            Message(PricesUpdatedMsg, UpdatedLines, SkippedLines);
    end;

    local procedure IsPriceUpdateApplicable(SalesLine: Record "Sales Line"): Boolean
    begin
        if SalesLine."No." = '' then
            exit(false);

        exit(SalesLine.Type in [SalesLine.Type::Item, SalesLine.Type::Resource, SalesLine.Type::"G/L Account"]);
    end;

    local procedure RefreshPriceOnSalesLine(var SalesLine: Record "Sales Line")
    begin
        SalesLine.SetHideValidationDialog(true);
        SalesLine.UpdateUnitPrice(0);
    end;

    #endregion salesorderprices

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSalesPriceV16(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; Season: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetWholeDiscountExit(var TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface Microsoft.Pricing.PriceList."Line With Price"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSalesPrice_FN(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroup: Code[10]; PriceDate: Date; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetGrossSalesPriceForLocation_FN(SalesLineType: Enum "Sales Line Type"; SourceNo: Code[20]; ItemVariantCode: Code[10]; LocationCode: Code[10]; UnitOfMeasureCode: Code[10]; PriceDate: Date; var Result: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetWholeDiscount(var TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface Microsoft.Pricing.PriceList."Line With Price"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetGrossSalesPriceForLocation_OnBeforeExit(var SalesLine: Record "Sales Line"; LocationCode: Code[10]; var Price: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFillSalesLineOnBeforeCheckVATCalcType(var SalesLine: Record "Sales Line"; VATPostingSetup: Record "VAT Posting Setup"; var IsHandled: Boolean)
    begin
    end;
}