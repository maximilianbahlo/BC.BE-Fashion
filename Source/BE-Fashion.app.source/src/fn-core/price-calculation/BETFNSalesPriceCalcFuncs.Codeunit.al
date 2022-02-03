/// <summary>
/// [cronus-object-functions]
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5138715 "BET FN Sales Price Calc Funcs"
{

    trigger OnRun()
    begin
    end;

    procedure GetSalesPrice_FN(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; UOM: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroup: Code[10]; PriceDate: Date)
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        if PriceCalculationMgt.IsExtendedPriceCalculationEnabled() then
            GetSalesPriceV16(SalesLine, CustomerCode, ItemNo, ItemVariant, UOM, CurrencyCode, SeasonCode, CustomerPriceGroup, PriceDate)
        else
            GetSalesPriceV15(SalesLine, CustomerCode, ItemNo, ItemVariant, CurrencyCode, SeasonCode, CustomerPriceGroup, PriceDate);
    end;

    #region v15

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure GetSalesPriceV15(var SalesLine_PT: Record "Sales Line"; CustomerCode_P: Code[20]; ItemNo_P: Code[20]; ItemVariant_PT: Record "Item Variant"; CurrencyCode_P: Code[10]; Season_P: Code[10]; PriceGroup_P: Code[10]; Date_P: Date)
    var
        ColAss_LT: Record "BET FN Colours Assigned";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        Customer_LT: Record Customer;
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 31.07.2019
        // Ermittelung des aktuellen Verkaufspreises für übergebene Parameter.
        // Aus COD7000 "Sales Price Calc. Mgt."
        Clear(SalesLine_PT);
        SalesLine_PT.Reset();

        SalesLine_PT."Sell-to Customer No." := CustomerCode_P;
        SalesLine_PT."Customer Price Group" := PriceGroup_P;
        SalesLine_PT.Type := SalesLine_PT.Type::Item;
        SalesLine_PT."No." := ItemNo_P;
        SalesLine_PT."Variant Code" := ItemVariant_PT.Code;
        SalesLine_PT."BET FN Size Run" := ItemVariant_PT."BET FN Size Run";
        SalesLine_PT."BET FN Size" := ItemVariant_PT."BET FN Size";
        SalesLine_PT."BET FN Colour" := ItemVariant_PT."BET FN Colour";
        SalesLine_PT."BET FN Order Season" := Season_P;

        ColAss_LT.Reset();
        if ItemVariant_PT."Item No." <> '' then
            if ColAss_LT.Get(ItemVariant_PT."Item No.", ItemVariant_PT."BET FN Colour") then
                SalesLine_PT."BET FN Statistic Colour Code" := ColAss_LT."Statistic Colour Code";  // BEDAV USC 16.10.15

        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT."No." := '0'; // skip no. series finding fn ticket #447.
        TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;

        TempSalesHeader_LTT."Posting Date" := Date_P;
        TempSalesHeader_LTT."Shipment Date" := Date_P;
        TempSalesHeader_LTT."Order Date" := Date_P;
        TempSalesHeader_LTT."Document Date" := Date_P;

        //BEDAV TK 07.08.2015 Ticket 28
        if (CustomerCode_P <> '') and
           (Customer_LT.Get(CustomerCode_P)) then begin
            TempSalesHeader_LTT."Prices Including VAT" := Customer_LT."Prices Including VAT";
            SalesLine_PT."VAT Bus. Posting Group" := Customer_LT."VAT Bus. Posting Group";
        end else
            //ENDE
            if PriceGroup_P <> '' then begin
                CustomerPriceGroup_LT.Get(PriceGroup_P);
                TempSalesHeader_LTT."Prices Including VAT" := CustomerPriceGroup_LT."Price Includes VAT";
                SalesLine_PT."VAT Bus. Posting Group" := CustomerPriceGroup_LT."VAT Bus. Posting Gr. (Price)";
            end;

        if CustomerCode_P <> '' then
            TempSalesHeader_LTT.Validate("Sell-to Customer No.", CustomerCode_P);

        TempSalesHeader_LTT.Validate("Currency Code", CurrencyCode_P);

        SalesPriceCalcMgt_LC.FindSalesLinePrice(TempSalesHeader_LTT, SalesLine_PT, 0);
    end;

    #endregion v15
    #region v16

    /// <summary>
    /// Ermittlung des aktuellen Verkaufspreises für übergebene Parameter.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="CustomerCode"></param>
    /// <param name="ItemNo_P"></param>
    /// <param name="ItemVariant"></param>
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
    /// <param name="ItemNo_P"></param>
    /// <param name="ItemVariant"></param>
    /// <param name="CurrencyCode"></param>
    /// <param name="SeasonCode"></param>
    /// <param name="CustomerPriceGroupCode"></param>
    /// <param name="PriceDate"></param>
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
    /// <param name="ItemNo_P"></param>
    /// <param name="ItemVariant"></param>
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
    local procedure FillSalesLine(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariantCode: Code[10]; UOM: Code[10]; SizeRunCode: Code[20]; SizeCode: Code[10]; ColourCode: Code[10]; CurrencyCode: Code[10]; SeasonCode: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        Item: Record Item;
        Customer: Record Customer;
        CustomerPriceGroup: Record "Customer Price Group";
        VATPostingSetup: Record "VAT Posting Setup";
    begin
        SalesLine."Sell-to Customer No." := CustomerCode;
        SalesLine."Customer Price Group" := CustomerPriceGroupCode;
        SalesLine.Type := SalesLine.Type::Item;
        SalesLine."No." := ItemNo;
        SalesLine."Variant Code" := ItemVariantCode;
        SalesLine."BET FN Size Run" := SizeRunCode;
        SalesLine."BET FN Size" := SizeCode;
        SalesLine."BET FN Colour" := ColourCode;
        SalesLine."BET FN Order Season" := SeasonCode;

        if BETFNColoursAssigned.Get(ItemNo, ColourCode) then
            SalesLine."BET FN Statistic Colour Code" := BETFNColoursAssigned."Statistic Colour Code";

        SalesLine."Posting Date" := PriceDate;
        SalesLine."Shipment Date" := PriceDate;
        SalesLine."BET FN Order Date" := PriceDate;
        SalesLine."Currency Code" := CurrencyCode;
        SalesLine."Unit of Measure Code" := UOM;

        Item.Get(ItemNo);
        SalesLine."VAT Prod. Posting Group" := Item."VAT Prod. Posting Group";

        if (SalesLine."Sell-to Customer No." <> '') and (Customer.Get(SalesLine."Sell-to Customer No.")) then begin
            // SalesHeader."Prices Including Tax" := Customer."Prices Including VAT";
            SalesLine."VAT Bus. Posting Group" := Customer."VAT Bus. Posting Group";
        end else
            if SalesLine."Customer Price Group" <> '' then begin
                CustomerPriceGroup.Get(SalesLine."Customer Price Group");
                SalesLine."VAT Bus. Posting Group" := CustomerPriceGroup."VAT Bus. Posting Gr. (Price)";
            end;

        if VATPostingSetup.Get(SalesLine."VAT Bus. Posting Group", SalesLine."VAT Prod. Posting Group") then
            SalesLine."VAT %" := VATPostingSetup."VAT %";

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
        if (SalesLine."Sell-to Customer No." <> '') and Customer.Get(SalesLine."Sell-to Customer No.") then begin
            SalesHeader."Prices Including VAT" := Customer."Prices Including VAT";
        end else
            if (SalesLine."Customer Price Group" <> '') and CustomerPriceGroup.get(SalesLine."Customer Price Group") then begin
                SalesHeader."Prices Including VAT" := CustomerPriceGroup."Price Includes VAT";
            end;
    end;

    /// <summary>
    /// Trigger price calculation on sales line.
    /// </summary>
    /// <param name="SalesLine">target sales line</param>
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
    /// <param name="PriceDate"></param>
    /// <returns></returns>
    procedure GetGrossSalesPriceForLocation_FN(SalesLineType: Enum "Sales Line Type"; SourceNo: Code[20];
                                                                 ItemVariantCode: Code[10];
                                                                 LocationCode: Code[10];
                                                                 PriceDate: Date): Decimal
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        CustomerPriceGroup: Record "Customer Price Group";
        ItemVariant: Record "Item Variant";
        Location: Record Location;
        SalesLine: Record "Sales Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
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
                    BETFNSalesPriceCalcFuncs.GetSalesPrice_FN(SalesLine, '', SourceNo, ItemVariant, '', CustomerPriceGroup."BET FN Currency Code", '', CustomerPriceGroup.Code, PriceDate);
                    exit(SalesLine."Unit Price");
                end;
        end;
    end;

    #endregion v16

    #region salespricecalc_eh

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure SetSuggestedRetailPriceV15(var SalesLine: Record "Sales Line"; var SalesPrice: Record "Sales Price"; CalledByFieldNo: Integer)
    begin
        // beterna SKe 05.08.2019
        // "Suggested Retail Price" auf Sales Line füllen
        // Ersetzt durch SetSuggestedRetailPriceV16().
        if SalesLine.Type = SalesLine.Type::Item then
            if (SalesLine."BET FN Suggested Retail Price" <> 0) or
            not ((CalledByFieldNo = SalesLine.FieldNo(SalesLine.Quantity)) or
                (CalledByFieldNo = SalesLine.FieldNo(SalesLine."Variant Code")))
            then
                SalesLine."BET FN Suggested Retail Price" := SalesPrice."BET FN Suggested Retail Price";
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure FindSalesLineDiscWithShipmentDate(var SalesLine_PT: Record "Sales Line"; var SalesHeader_PT: Record "Sales Header"; var TempSalesLineDisc_PT: Record "Sales Line Discount" temporary; StartingDate_P: Date; Qty_P: Decimal; QtyPerUOM_P: Decimal; ShowAll_P: Boolean; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // Zeilenrabattfindung im Verkaufsauftrag anhand des Warenausgangsdatums
        // Ersetzt durch FindSalesPriceWithShipmentDateV16().
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then begin
            Item_LT.Get(SalesLine_PT."No.");
            SalesPriceCalcMgt_LC.FindSalesLineDisc(
              TempSalesLineDisc_PT, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Bill-to Contact No.",
              SalesLine_PT."Customer Disc. Group", '', SalesLine_PT."No.", Item_LT."Item Disc. Group", SalesLine_PT."Variant Code", SalesLine_PT."Unit of Measure Code",
              SalesHeader_PT."Currency Code", SalesLine_PT."Shipment Date", ShowAll_P);

            IsHandled_P := true;
        end;
    end;

    // Für V16 nicht notwendig. Ist im Cronus-Standard gelöst.
    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure CheckIfDiscountIsValidForShipmentDate(var SalesLine_PT: Record "Sales Line"; var SalesLineDiscount_PT: Record "Sales Line Discount")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsLessThanErr: Label '%1 is less than %2 in the %3.', Comment = '%1, %2, %3';
    begin
        // beterna SKe 07.08.2019
        // Rabattauswahl im Verkaufsauftrag anhand des Warenausgangsdatums
        // Für V16 nicht notwendig. Ist im Cronus-Standard gelöst. #13635
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then
            if SalesLineDiscount_PT."Starting Date" > SalesLine_PT."Shipment Date" then
                Error(
                  IsLessThanErr,
                  SalesLine_PT.FieldCaption("Shipment Date"),
                  SalesLineDiscount_PT.FieldCaption("Starting Date"),
                  SalesLineDiscount_PT.TableCaption());
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure CheckIfPriceIsValidForShipmentDate(var SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; var TempSalesPrice_PT: Record "Sales Price" temporary)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsLessThanErr: Label '%1 is less than %2 in the %3.', Comment = '%1, %2, %3';
    begin
        // beterna SKe 07.08.2019
        // Preisauswahl im Verkaufsauftrag anhand des Warenausgangsdatums
        // Für V16 nicht notwendig. Ist im Cronus-Standard gelöst. #13635
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then
            if TempSalesPrice_PT."Starting Date" > SalesLine_PT."Shipment Date" then
                Error(
                  IsLessThanErr,
                  SalesLine_PT.FieldCaption("Shipment Date"),
                  TempSalesPrice_PT.FieldCaption("Starting Date"),
                  TempSalesPrice_PT.TableCaption());
    end;

    // Ersetzt durch FillGrossSalesPriceWithRetailCustPriceGroup(), FillGrossSalesPriceWithRetailCustPriceGroup() #13192.
    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '23.08.2021 BE-Fashion 18.3')]
    procedure FindItemJnlLinePrice_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item: Record "Item";
        TempSalesPrice: Record "Sales Price" temporary;
        SalesPriceCalcMgt: Codeunit "Sales Price Calc. Mgt.";
        FoundSalesPrice: Boolean;
    begin
        IsHandled := true;
        SalesPriceCalcMgt.SetCurrency('', 0, 0D);
        SalesPriceCalcMgt.SetVAT(false, 0, 0, '');
        SalesPriceCalcMgt.SetUoM(Abs(ItemJournalLine.Quantity), ItemJournalLine."Qty. per Unit of Measure");
        ItemJournalLine.TestField(ItemJournalLine."Qty. per Unit of Measure");
        Item.Get(ItemJournalLine."Item No.");
        SalesPriceCalcMgt.SetItem(Item."No.");

        FashionSetup_LT.Get();
        if FashionSetup_LT."Retail Price Group" <> '' then
            SalesPriceCalcMgt.FindSalesPrice(TempSalesPrice, '', '', FashionSetup_LT."Retail Price Group", '',
                           ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code", '', ItemJournalLine."Posting Date", false)
        else
            SalesPriceCalcMgt.FindSalesPrice(TempSalesPrice, '', '', '', '',
                           ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code", '', ItemJournalLine."Posting Date", false);

        SalesPriceCalcMgt.CalcBestUnitPrice(TempSalesPrice);
        if FoundSalesPrice or
           not ((CalledByFieldNo = ItemJournalLine.FieldNo(ItemJournalLine.Quantity)) or
                (CalledByFieldNo = ItemJournalLine.FieldNo(ItemJournalLine."Variant Code")))
        then begin
            if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then
                // Fashion Preis bei Verkauf übergeben
                ItemJournalLine.Validate(ItemJournalLine."Unit Amount", TempSalesPrice."Unit Price");

            if TempSalesPrice."Price Includes VAT" and
               (TempSalesPrice."Currency Code" = '') then begin
                ItemJournalLine.Validate(ItemJournalLine."BET FN Gross Sales Price LCY", TempSalesPrice."BET FN Origin Price Incl VAT");
                ItemJournalLine.Validate(ItemJournalLine."BET FN Real Gs Sales Pr LCY", TempSalesPrice."BET FN Origin Price Incl VAT");
            end;
        end;

    end;

    procedure SetWholeDiscountOnSalesLineV15(var SalesLine_PT: Record "Sales Line"; SalesHeader_PT: Record "Sales Header"; var IsHandled_P: Boolean)
    begin
        // beterna SKe 19.09.2019
        // Set "whole discount" and skip discount finding
        // Ersetzt durch SetWholeDiscountOnSalesLineV16()
        IsHandled_P := false;
        if (SalesHeader_PT."BET FN Whole Discount Pctg" <> 0) and (SalesLine_PT."BET FN Price From Sales Inv No" = '') then begin
            SalesLine_PT."Line Discount %" := SalesHeader_PT."BET FN Whole Discount Pctg";
            IsHandled_P := true;
        end;
    end;

    /// <summary>
    /// Set "whole discount" and skip discount finding.
    /// </summary>
    /// <param name="TempPriceListLine">current temp price list line</param>
    /// <param name="CurrLineWithPrice">current sales line</param>
    /// <returns>true if discount from header is used.</returns>
    procedure SetWholeDiscountOnSalesLineV16(TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface "Line With Price"): Boolean
    var
        Line: Variant;
        Header: Variant;
        SalesLine: Record "Sales Line";
        SalesHeader: Record "Sales Header";
    begin
        // beterna SKe 19.07.2021
        if (CurrLineWithPrice.GetTableNo() = Database::"Sales Line") then begin
            CurrLineWithPrice.GetLine(Header, Line);
            SalesLine := Line;
            SalesHeader := Header;
            if (SalesHeader."BET FN Whole Discount Pctg" <> 0) and (SalesLine."BET FN Price From Sales Inv No" = '') then begin
                SalesLine."Line Discount %" := SalesHeader."BET FN Whole Discount Pctg";
                Line := SalesLine;
                CurrLineWithPrice.SetLine(Enum::"Price Type"::Sale, Line);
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
    procedure CalcGrossSalesPriceForLocationCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        if xSalesLine."Location Code" <> SalesLine."Location Code" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for Shipment Date.
    /// </summary>
    procedure CalcGrossSalesPriceForShipmentDate(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        // beterna SKe 10.09.2019
        if xSalesLine."Shipment Date" <> SalesLine."Shipment Date" then
            SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for Variant Code.
    /// </summary>
    procedure CalcGrossSalesPriceForVariantCode(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        // beterna SKe 10.09.2019
        SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Get Gross Sales Price for standard items without variants.
    /// </summary>
    procedure CalcGrossSalesPriceForItemNo(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    begin
        // beterna SKe 10.09.2019
        SalesLine.Validate(SalesLine."BET FN Gross Sales Price LCY", GetGrossSalesPriceForLocation_FN(SalesLine.Type, SalesLine."No.", SalesLine."Variant Code", SalesLine."Location Code", SalesLine."Shipment Date"))
    end;

    /// <summary>
    /// Execute price finding in sales order using shipment date.
    /// </summary>
    procedure CalcUnitPriceOnChangedShipmentDate(var SalesLine: Record "Sales Line"; var xSalesLine: Record "Sales Line"; CurrFieldNo: Integer)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna SKe 06.08.2019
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
    /// <param name="SalesHeader"></param>
    /// <param name="SalesLine"></param>
    procedure FindSalesPriceWithShipmentDateV16(var DocumentDate: Date; SalesLine: Record "Sales Line")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna SKe 16.07.2021
        // Wenn der VK-Preis per WA-Datum gefunden werden soll, wird im Price Calculation Buffer das Document Date überschrieben
        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if (BETFNFashionSetup."Sales Price per Shipment Date") and (SalesLine."Shipment Date" <> 0D) then
            DocumentDate := SalesLine."Shipment Date";
    end;

    /// <summary>
    /// Fill "Suggested Retail Price" on sales line.
    /// </summary>
    procedure SetSuggestedRetailPriceV16(var SalesLine: Record "Sales Line"; PriceListLine: Record "Price List Line"; AmountType: Enum "Price Amount Type")
    begin
        if (AmountType = AmountType::Price) then
            SalesLine."BET FN Suggested Retail Price" := PriceListLine."BET FN Suggested Retail Price";
    end;

    procedure FindSalesPriceWithShipmentDateV15(var SalesLine_PT: Record "Sales Line"; var SalesHeader_PT: Record "Sales Header"; var TempSalesPrice_PT: Record "Sales Price" temporary; Currency_P: Record Currency; CurrencyFactor_P: Decimal; StartingDate_P: Date; Qty_P: Decimal; QtyPerUOM_P: Decimal; ShowAll_P: Boolean; var InHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums
        // Ersetzt durch FindSalesPriceWithShipmentDateV16()
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then begin
            SalesPriceCalcMgt_LC.FindSalesPrice(
                    TempSalesPrice_PT, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Bill-to Contact No.",
                    SalesLine_PT."Customer Price Group", '', SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Unit of Measure Code",
                    SalesHeader_PT."Currency Code", SalesLine_PT."Shipment Date", ShowAll_P);
            InHandled_P := true;
        end;
    end;

    #endregion saleslineprice_eh

    #region itemjournallineprice_eh

    procedure SetRetailCustomerPriceGroup(PriceType: Enum "Price Type"; var PriceSourceList: Codeunit "Price Source List")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna SKe 19.07.2021
        if PriceType <> PriceType::Sale then
            exit;

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);
        if BETFNFashionSetup."Retail Price Group" <> '' then begin
            PriceSourceList.Add("Price Source Type"::"All Customers");
            PriceSourceList.Add("Price Source Type"::"Customer Price Group", BETFNFashionSetup."Retail Price Group");
        end;
    end;

    #endregion itemjournallineprice_eh

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSalesPriceV16(var SalesLine: Record "Sales Line"; CustomerCode: Code[20]; ItemNo: Code[20]; ItemVariant: Record "Item Variant"; CurrencyCode: Code[10]; Season: Code[10]; CustomerPriceGroupCode: Code[10]; PriceDate: Date; var IsHandled: Boolean)
    begin
    end;
}

