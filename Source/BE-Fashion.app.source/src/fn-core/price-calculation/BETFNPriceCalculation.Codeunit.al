/// <summary>
/// [price-calculation]
/// Modules: 
/// </summary>
codeunit 5079243 "BET FN Price Calculation" implements "Price Calculation"
{
    trigger OnRun()
    var
        PriceCalculationSetup: Record "Price Calculation Setup";
    begin
        PriceCalculationSetup.SetRange(Implementation, PriceCalculationSetup.Implementation::"Business Central (Version 16.0)");
        PriceCalculationSetup.DeleteAll();
        AddSupportedSetup(PriceCalculationSetup);
        PriceCalculationSetup.ModifyAll(Default, true);
    end;

    var
        CurrPriceCalculationSetup: Record "Price Calculation Setup";
        CurrLineWithPrice: Interface "Line With Price";
        PickedWrongMinQtyErr: Label 'The quantity in the line is below the minimum quantity of the picked price list line.';
        TempTableErr: Label 'The table passed as a parameter must be temporary.';

    /// <summary>
    /// GetLine.
    /// </summary>
    /// <param name="Line">VAR Variant.</param>
    procedure GetLine(var Line: Variant)
    begin
        CurrLineWithPrice.GetLine(Line);
    end;

    /// <summary>
    /// Init.
    /// </summary>
    /// <param name="NewLineWithPrice">Interface "Line With Price".</param>
    /// <param name="PriceCalculationSetup">Record "Price Calculation Setup".</param>
    procedure Init(NewLineWithPrice: Interface "Line With Price"; PriceCalculationSetup: Record "Price Calculation Setup")
    begin
        CurrLineWithPrice := NewLineWithPrice;
        CurrPriceCalculationSetup := PriceCalculationSetup;
    end;

    /// <summary>
    /// ApplyDiscount.
    /// </summary>
    procedure ApplyDiscount()
    var
        TempPriceListLine: Record "Price List Line" temporary;
        BETFNPurchPriceCalcFuncs: Codeunit "BET FN Purch Price Calc Funcs";
        BETFNSalesPriceCalcFuncs: Codeunit "BET FN Sales Price Calc Funcs";
        PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
        FoundPrice: Boolean;
        AmountType: Enum "Price Amount Type";
    begin
        if not HasAccess(CurrLineWithPrice.GetPriceType(), AmountType::Discount) then
            exit;
        if not CurrLineWithPrice.IsDiscountAllowed() then
            exit;
        CurrLineWithPrice.Verify();

        // BE-terna Fashion ..
        // Set "whole discount" from header as line discount.
        if BETFNSalesPriceCalcFuncs.SetWholeDiscountOnSalesLineV16(TempPriceListLine, CurrLineWithPrice) then
            exit;

        if BETFNPurchPriceCalcFuncs.SetTotalDiscountOnPurchaseLineV16(TempPriceListLine, CurrLineWithPrice) then
            exit;
        // .. BE-terna Fashion 

        if not CurrLineWithPrice.CopyToBuffer(PriceCalculationBufferMgt) then
            exit;
        if FindLines(AmountType::Discount, TempPriceListLine, PriceCalculationBufferMgt, false) then
            FoundPrice := CalcBestAmount(AmountType::Discount, PriceCalculationBufferMgt, TempPriceListLine);
        if not FoundPrice then
            PriceCalculationBufferMgt.FillBestLine(AmountType::Discount, TempPriceListLine);
        CurrLineWithPrice.SetPrice(AmountType::Discount, TempPriceListLine);
    end;

    /// <summary>
    /// ApplyPrice.
    /// </summary>
    /// <param name="CalledByFieldNo">Integer.</param>
    procedure ApplyPrice(CalledByFieldNo: Integer)
    var
        TempPriceListLine: Record "Price List Line" temporary;
        BETFNPurchPriceCalcFuncs: Codeunit "BET FN Purch Price Calc Funcs";
        PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
        FoundLines: Boolean;
        FoundPrice: Boolean;
        FoundSurcharge: Boolean;
        AmountType: Enum "Price Amount Type";
    begin
        if not HasAccess(CurrLineWithPrice.GetPriceType(), AmountType::Price) then
            exit;
        CurrLineWithPrice.Verify();
        if not CurrLineWithPrice.CopyToBuffer(PriceCalculationBufferMgt) then
            exit;
        FoundLines := FindLines(AmountType::Price, TempPriceListLine, PriceCalculationBufferMgt, false);
        if FoundLines then
            FoundPrice := CalcBestAmount(AmountType::Price, PriceCalculationBufferMgt, TempPriceListLine);
        if not FoundPrice then
            PriceCalculationBufferMgt.FillBestLine(AmountType::Price, TempPriceListLine);
        // BE-terna Fashion ..
        FoundSurcharge := BETFNPurchPriceCalcFuncs.VendorOversizeSurchargeV16(TempPriceListLine, CurrLineWithPrice);
        if FoundSurcharge then
            FoundPrice := true;
        // .. BE-terna Fashion
        if CurrLineWithPrice.IsPriceUpdateNeeded(AmountType::Price, FoundLines, CalledByFieldNo) then
            CurrLineWithPrice.SetPrice(AmountType::Price, TempPriceListLine);
        CurrLineWithPrice.Update(AmountType::Price);
    end;

    /// <summary>
    /// CountDiscount.
    /// </summary>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Result of type Integer.</returns>
    procedure CountDiscount(ShowAll: Boolean) Result: Integer;
    var
        TempPriceListLine: Record "Price List Line" temporary;
        AmountType: Enum "Price Amount Type";
    begin
        if FindPriceLines(AmountType::Discount, ShowAll, TempPriceListLine) then
            Result := TempPriceListLine.Count()
    end;

    /// <summary>
    /// CountPrice.
    /// </summary>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Result of type Integer.</returns>
    procedure CountPrice(ShowAll: Boolean) Result: Integer;
    var
        TempPriceListLine: Record "Price List Line" temporary;
        AmountType: Enum "Price Amount Type";
    begin
        if FindPriceLines(AmountType::Price, ShowAll, TempPriceListLine) then
            Result := TempPriceListLine.Count()
    end;

    local procedure FindPriceLines(AmountType: Enum "Price Amount Type"; ShowAll: Boolean; var TempPriceListLine: Record "Price List Line" temporary): Boolean;
    var
        PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
    begin
        if CurrLineWithPrice.CopyToBuffer(PriceCalculationBufferMgt) then
            exit(FindLines(AmountType, TempPriceListLine, PriceCalculationBufferMgt, ShowAll));
    end;

    /// <summary>
    /// FindDiscount.
    /// </summary>
    /// <param name="TempPriceListLine">VAR Record "Price List Line".</param>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Found of type Boolean.</returns>
    procedure FindDiscount(var TempPriceListLine: Record "Price List Line"; ShowAll: Boolean) Found: Boolean;
    var
        AmountType: Enum "Price Amount Type";
    begin
        Found := FindPriceLines(AmountType::Discount, ShowAll, TempPriceListLine);
    end;

    /// <summary>
    /// FindPrice.
    /// </summary>
    /// <param name="TempPriceListLine">VAR Record "Price List Line".</param>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Found of type Boolean.</returns>
    procedure FindPrice(var TempPriceListLine: Record "Price List Line"; ShowAll: Boolean) Found: Boolean;
    var
        AmountType: Enum "Price Amount Type";
    begin
        Found := FindPriceLines(AmountType::Price, ShowAll, TempPriceListLine);
    end;

    local procedure HasAccess(PriceType: Enum "Price Type"; AmountType: Enum "Price Amount Type"): Boolean;
    var
        PurchaseDiscountAccess: Record "Purchase Discount Access";
        PurchasePriceAccess: Record "Purchase Price Access";
        SalesDiscountAccess: Record "Sales Discount Access";
        SalesPriceAccess: Record "Sales Price Access";
    begin
        case PriceType of
            "Price Type"::Purchase:
                case AmountType of
                    "Price Amount Type"::Discount:
                        exit(PurchaseDiscountAccess.ReadPermission());
                    "Price Amount Type"::Price:
                        exit(PurchasePriceAccess.ReadPermission());
                end;
            "Price Type"::Sale:
                case AmountType of
                    "Price Amount Type"::Discount:
                        exit(SalesDiscountAccess.ReadPermission());
                    "Price Amount Type"::Price:
                        exit(SalesPriceAccess.ReadPermission());
                end;
        end;
        exit(true);
    end;

    /// <summary>
    /// \
    /// </summary>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Result of type Boolean.</returns>
    procedure IsDiscountExists(ShowAll: Boolean) Result: Boolean;
    var
        TempPriceListLine: Record "Price List Line" temporary;
    begin
        Result := FindDiscount(TempPriceListLine, ShowAll);
    end;

    /// <summary>
    /// IsPriceExists.
    /// </summary>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable Result of type Boolean.</returns>
    procedure IsPriceExists(ShowAll: Boolean) Result: Boolean;
    var
        TempPriceListLine: Record "Price List Line" temporary;
    begin
        Result := FindPrice(TempPriceListLine, ShowAll);
    end;

    /// <summary>
    /// PickDiscount.
    /// </summary>
    procedure PickDiscount()
    var
        AmountType: Enum "Price Amount Type";
    begin
        Pick(AmountType::Discount, true);
    end;

    /// <summary>
    /// PickPrice.
    /// </summary>
    procedure PickPrice()
    var
        AmountType: Enum "Price Amount Type";
    begin
        Pick(AmountType::Price, true);
    end;

    local procedure Pick(AmountType: Enum "Price Amount Type"; ShowAll: Boolean)
    var
        TempPriceListLine: Record "Price List Line" temporary;
        PriceAssetList: Codeunit "Price Asset List";
        PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
        GetPriceLine: Page "Get Price Line";
    begin
        if not HasAccess(CurrLineWithPrice.GetPriceType(), AmountType) then
            exit;
        CurrLineWithPrice.Verify();
        if not CurrLineWithPrice.CopyToBuffer(PriceCalculationBufferMgt) then
            exit;
        if FindLines(AmountType, TempPriceListLine, PriceCalculationBufferMgt, ShowAll) then begin
            PriceCalculationBufferMgt.GetAssets(PriceAssetList);
            GetPriceLine.SetDataCaptionExpr(PriceAssetList);
            GetPriceLine.SetForLookup(CurrLineWithPrice, AmountType, TempPriceListLine);
            if GetPriceLine.RunModal() = Action::LookupOK then begin
                GetPriceLine.GetRecord(TempPriceListLine);
                if not PriceCalculationBufferMgt.IsInMinQty(TempPriceListLine) then
                    Error(PickedWrongMinQtyErr);
                PriceCalculationBufferMgt.VerifySelectedLine(TempPriceListLine);
                PriceCalculationBufferMgt.ConvertAmount(AmountType, TempPriceListLine);
                CurrLineWithPrice.SetPrice(AmountType, TempPriceListLine);
                CurrLineWithPrice.Update(AmountType);
                CurrLineWithPrice.ValidatePrice(AmountType);
            end;
        end;
    end;

    /// <summary>
    /// ShowPrices.
    /// </summary>
    /// <param name="TempPriceListLine">VAR Record "Price List Line".</param>
    procedure ShowPrices(var TempPriceListLine: Record "Price List Line")
    var
        GetPriceLine: Page "Get Price Line";
        AmountType: Enum "Price Amount Type";
    begin
        if not TempPriceListLine.IsEmpty() then begin
            GetPriceLine.SetForLookup(CurrLineWithPrice, AmountType::Price, TempPriceListLine);
            GetPriceLine.RunModal();
        end;
    end;

    local procedure AddSupportedSetup(var TempPriceCalculationSetup: Record "Price Calculation Setup" temporary)
    begin
        TempPriceCalculationSetup.Init();
        // BE-terna Fashion
        // statt:
        // TempPriceCalculationSetup.Validate(Implementation, TempPriceCalculationSetup.Implementation::"Business Central (Version 16.0)");
        TempPriceCalculationSetup.Validate(Implementation, TempPriceCalculationSetup.Implementation::"BET FN BE-Fashion");
        // ... BE-terna Fashion
        TempPriceCalculationSetup.Method := TempPriceCalculationSetup.Method::"Lowest Price";
        TempPriceCalculationSetup.Enabled := not IsDisabled();
        TempPriceCalculationSetup.Default := true;
        TempPriceCalculationSetup.Type := TempPriceCalculationSetup.Type::Purchase;
        TempPriceCalculationSetup.Insert(true);
        TempPriceCalculationSetup.Type := TempPriceCalculationSetup.Type::Sale;
        TempPriceCalculationSetup.Insert(true);
    end;

    local procedure IsDisabled() Result: Boolean;
    begin
        OnIsDisabled(Result);
    end;

    local procedure PickBestLine(AmountType: Enum "Price Amount Type"; PriceListLine: Record "Price List Line"; var BestPriceListLine: Record "Price List Line"; var FoundBestLine: Boolean)
    begin
        if IsImprovedLine(PriceListLine, BestPriceListLine) or not IsDegradedLine(PriceListLine, BestPriceListLine) then begin
            if IsImprovedLine(PriceListLine, BestPriceListLine) and not IsDegradedLine(PriceListLine, BestPriceListLine) then
                Clear(BestPriceListLine);
            if IsBetterLine(PriceListLine, AmountType, BestPriceListLine) then begin
                BestPriceListLine := PriceListLine;
                FoundBestLine := true;
            end;
        end;
        OnAfterPickBestLine(AmountType, PriceListLine, BestPriceListLine, FoundBestLine);
    end;

    local procedure IsDegradedLine(PriceListLine: Record "Price List Line"; BestPriceListLine: Record "Price List Line") Result: Boolean
    begin
        Result :=
            IsBlankedValue(PriceListLine."Currency Code", BestPriceListLine."Currency Code") or
            IsBlankedValue(PriceListLine."Variant Code", BestPriceListLine."Variant Code");
    end;

    local procedure IsBlankedValue(LineValue: Text; BestLineValue: Text): Boolean
    begin
        exit((BestLineValue <> '') and (LineValue = ''));
    end;

    local procedure IsImprovedLine(PriceListLine: Record "Price List Line"; BestPriceListLine: Record "Price List Line") Result: Boolean
    begin
        Result :=
            IsSetValue(PriceListLine."Currency Code", BestPriceListLine."Currency Code") or
            IsSetValue(PriceListLine."Variant Code", BestPriceListLine."Variant Code");
    end;

    local procedure IsSetValue(LineValue: Text; BestLineValue: Text): Boolean
    begin
        exit((BestLineValue = '') and (LineValue <> ''));
    end;

    /// <summary>
    /// IsBetterLine.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="BestPriceListLine">Record "Price List Line".</param>
    /// <returns>Return variable Result of type Boolean.</returns>
    procedure IsBetterLine(var PriceListLine: Record "Price List Line"; AmountType: Enum "Price Amount Type"; BestPriceListLine: Record "Price List Line") Result: Boolean;
    begin
        if AmountType = AmountType::Discount then
            Result := PriceListLine."Line Discount %" > BestPriceListLine."Line Discount %"
        else
            case PriceListLine."Price Type" of
                PriceListLine."Price Type"::Sale:
                    Result := IsBetterPrice(PriceListLine, PriceListLine."Unit Price", BestPriceListLine);
                PriceListLine."Price Type"::Purchase:
                    Result := IsBetterPrice(PriceListLine, PriceListLine."Direct Unit Cost", BestPriceListLine);
            end;
        OnAfterIsBetterLine(PriceListLine, AmountType, BestPriceListLine, Result);
    end;

    local procedure IsBetterPrice(var PriceListLine: Record "Price List Line"; Price: Decimal; BestPriceListLine: Record "Price List Line"): Boolean;
    begin
        PriceListLine."Line Amount" := Price * (1 - PriceListLine."Line Discount %" / 100);
        if not BestPriceListLine.IsRealLine() then
            exit(true);
        exit(PriceListLine."Line Amount" < BestPriceListLine."Line Amount");
    end;

    /// <summary>
    /// AmountTypeFromPriceType.
    /// </summary>
    /// <param name="PriceType">Enum "Price Type".</param>
    /// <returns>Return variable AmountType of type Enum "Price Amount Type".</returns>
    [Obsolete('AmountType::Cost is replaced by the combination of AmountType::Price with PriceType::Purchase.', '17.0')]
    procedure AmountTypeFromPriceType(PriceType: Enum "Price Type") AmountType: Enum "Price Amount Type";
    begin
        case PriceType of
            PriceType::Sale:
                AmountType := AmountType::Price;
            PriceType::Purchase:
                AmountType := AmountType::Cost;
        end;
    end;

    /// <summary>
    /// FindLines.
    /// </summary>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="TempPriceListLine">Temporary VAR Record "Price List Line".</param>
    /// <param name="PriceCalculationBufferMgt">VAR Codeunit "Price Calculation Buffer Mgt.".</param>
    /// <param name="ShowAll">Boolean.</param>
    /// <returns>Return variable FoundLines of type Boolean.</returns>
    procedure FindLines(
        AmountType: Enum "Price Amount Type";
        var TempPriceListLine: Record "Price List Line" temporary;
        var PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt.";
        ShowAll: Boolean) FoundLines: Boolean;
    var
        PriceListLine: Record "Price List Line";
        PriceSource: Record "Price Source";
        PriceAssetList: Codeunit "Price Asset List";
        PriceSourceList: Codeunit "Price Source List";
        CurrLevel: Integer;
        Level: array[2] of Integer;
    begin
        if not TempPriceListLine.IsTemporary() then
            Error(TempTableErr);

        TempPriceListLine.Reset();
        TempPriceListLine.DeleteAll();

        PriceCalculationBufferMgt.SetFiltersOnPriceListLine(PriceListLine, AmountType, ShowAll);
        PriceCalculationBufferMgt.GetAssets(PriceAssetList);
        PriceCalculationBufferMgt.GetSources(PriceSourceList);
        PriceSourceList.GetMinMaxLevel(Level);
        for CurrLevel := Level[2] downto Level[1] do
            if not FoundLines then
                if PriceSourceList.First(PriceSource, CurrLevel) then
                    repeat
                        if PriceSource.IsForAmountType(AmountType) then begin
                            FoundLines :=
                                FoundLines or CopyLinesBySource(PriceListLine, PriceSource, PriceAssetList, TempPriceListLine);
                            PriceCalculationBufferMgt.RestoreFilters(PriceListLine);
                        end;
                    until not PriceSourceList.Next(PriceSource);

        exit(not TempPriceListLine.IsEmpty());
    end;

    /// <summary>
    /// CopyLinesBySource.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceSource">Record "Price Source".</param>
    /// <param name="PriceAssetList">VAR Codeunit "Price Asset List".</param>
    /// <param name="TempPriceListLine">Temporary VAR Record "Price List Line".</param>
    /// <returns>Return variable FoundLines of type Boolean.</returns>
    procedure CopyLinesBySource(
        var PriceListLine: Record "Price List Line";
        PriceSource: Record "Price Source";
        var PriceAssetList: Codeunit "Price Asset List";
        var TempPriceListLine: Record "Price List Line" temporary) FoundLines: Boolean;
    var
        PriceAsset: Record "Price Asset";
        CurrLevel: Integer;
        Level: array[2] of Integer;
    begin
        PriceAssetList.GetMinMaxLevel(Level);
        for CurrLevel := Level[2] downto Level[1] do
            if not FoundLines then
                if PriceAssetList.First(PriceAsset, CurrLevel) then
                    repeat
                        FoundLines :=
                            FoundLines or CopyLinesBySource(PriceListLine, PriceSource, PriceAsset, TempPriceListLine);
                    until not PriceAssetList.Next(PriceAsset);
    end;

    /// <summary>
    /// CopyLinesBySource.
    /// </summary>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <param name="PriceSource">Record "Price Source".</param>
    /// <param name="PriceAsset">Record "Price Asset".</param>
    /// <param name="TempPriceListLine">Temporary VAR Record "Price List Line".</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CopyLinesBySource(
        var PriceListLine: Record "Price List Line";
        PriceSource: Record "Price Source";
        PriceAsset: Record "Price Asset";
        var TempPriceListLine: Record "Price List Line" temporary): Boolean;
    begin
        PriceSource.FilterPriceLines(PriceListLine);
        PriceAsset.FilterPriceLines(PriceListLine);
        exit(PriceListLine.CopyFilteredLinesToTemporaryBuffer(TempPriceListLine));
    end;

    /// <summary>
    /// CalcBestAmount.
    /// </summary>
    /// <param name="AmountType">Enum "Price Amount Type".</param>
    /// <param name="PriceCalculationBufferMgt">VAR Codeunit "Price Calculation Buffer Mgt.".</param>
    /// <param name="PriceListLine">VAR Record "Price List Line".</param>
    /// <returns>Return variable FoundBestPrice of type Boolean.</returns>
    procedure CalcBestAmount(AmountType: Enum "Price Amount Type"; var PriceCalculationBufferMgt: Codeunit "Price Calculation Buffer Mgt."; var PriceListLine: Record "Price List Line") FoundBestPrice: Boolean;
    var
        BestPriceListLine: Record "Price List Line";
    begin
        PriceListLine.SetRange(Status, PriceListLine.Status::Active);
        if PriceListLine.FindSet() then
            repeat
                if PriceCalculationBufferMgt.IsInMinQty(PriceListLine) then begin
                    PriceCalculationBufferMgt.ConvertAmount(AmountType, PriceListLine);
                    PickBestLine(AmountType, PriceListLine, BestPriceListLine, FoundBestPrice);
                end;
            until PriceListLine.Next() = 0;
        if FoundBestPrice then
            PriceListLine := BestPriceListLine;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Price Calculation Mgt.", OnFindSupportedSetup, '', false, false)]
    local procedure OnFindImplementationHandler(var TempPriceCalculationSetup: Record "Price Calculation Setup" temporary)
    begin
        AddSupportedSetup(TempPriceCalculationSetup);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Company-Initialize", OnCompanyInitialize, '', false, false)]
    local procedure OnCompanyInitializeHandler()
    var
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";
    begin
        // New company gets "Best Price" calculation by default.
        /*
        AddSupportedSetup(TempPriceCalculationSetup);
        PriceCalculationSetup.DeleteAll();
        if TempPriceCalculationSetup.FindSet() then
            repeat
                PriceCalculationSetup := TempPriceCalculationSetup;
                PriceCalculationSetup.Default := true;
                PriceCalculationSetup.Insert();
            until TempPriceCalculationSetup.Next() = 0;
        */
        PriceCalculationMgt.Run();
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterIsBetterLine(PriceListLine: Record "Price List Line"; AmountType: Enum "Price Amount Type"; BestPriceListLine: Record "Price List Line"; var Result: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPickBestLine(AmountType: Enum "Price Amount Type"; PriceListLine: Record "Price List Line"; var BestPriceListLine: Record "Price List Line"; var FoundBestLine: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnIsDisabled(var Disabled: Boolean)
    begin
    end;

}
