/// <summary>
/// This Codeunit contains various extension functions for price lists.
/// [fn-core] [price-calculation]
/// </summary>
codeunit 5079244 "BET FN Price Calculation Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Calculation Header" = r,
                      tabledata "BET FN Calculation Line" = r,
                      tabledata "BET FN Price Mgt Detail Line" = r,
                      tabledata "BET FN Price Mgt Header" = r,
                      tabledata "BET FN Retail Action Assigned" = r,
                      tabledata "Customer Price Group" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    // SKe 24.08.2021 - #15228 added calculation.

    #region called from eh

    /// <summary>
    /// Copy currency code from customer price group to price list header.
    /// </summary>
    /// <param name="PriceListHeader">Specifies the target record.</param>
    /// <param name="PriceSource">Specifies the source record.</param>
    procedure GetCurrencyCodeFromCustomerPriceGroup(var PriceListHeader: Record "Price List Header"; PriceSource: Record "Price Source")
    var
        CustomerPriceGroup: Record "Customer Price Group";
    begin
        if (PriceSource."Source Group" <> PriceSource."Source Group"::Customer) or
            (PriceSource."Source Type" <> PriceSource."Source Type"::"Customer Price Group") or
            (System.IsNullGuid(PriceSource."Source ID")) then
            exit;

        CustomerPriceGroup.GetBySystemId(PriceSource."Source ID");
        PriceListHeader."Currency Code" := CustomerPriceGroup."BET FN Currency Code";
    end;

    /// <summary>
    /// Check if the currency code of the price list header corresponds to the currency code of the customer price group.
    /// </summary>
    /// <param name="PriceListHeader">Specifies the current record.</param>
    /// <param name="xPriceListHeader">Specifies the current record.</param>
    procedure CheckIfCurrencyBelongsToCustPrGroup(var PriceListHeader: Record "Price List Header"; var xPriceListHeader: Record "Price List Header")
    var
        CustomerPriceGroup: Record "Customer Price Group";
        IsHandled: Boolean;
        CurrencyNotCorrErr: Label 'The currency code %1 is not allowed. The customer price group %2 uses currency code %3 as default.', Comment = '%1, %2, %3';
    begin
        IsHandled := false;
        OnBeforeCheckIfCurrencyBelongsToCustPrGroup(PriceListHeader, xPriceListHeader, IsHandled);
        if IsHandled then
            exit;

        if (PriceListHeader."Source Group" <> PriceListHeader."Source Group"::Customer) or
            (PriceListHeader."Source Type" <> PriceListHeader."Source Type"::"Customer Price Group") then
            exit;

        if (PriceListHeader."Currency Code" <> xPriceListHeader."Currency Code") and (PriceListHeader."Currency Code" <> '') then
            if CustomerPriceGroup.GetBySystemId(PriceListHeader."Source ID") then
                Error(CurrencyNotCorrErr, PriceListHeader."Currency Code", CustomerPriceGroup.Code, CustomerPriceGroup."BET FN Currency Code");
    end;

    #endregion called from eh

    /// <summary>
    /// Shows the source document of a price list line.
    /// </summary>
    /// <param name="SourceType">Source Type</param>
    /// <param name="SourceID">Source SystemId</param>
    procedure LookupBETFNPriceListSourceType(SourceType: Enum "BET FN Price List Source Type"; SourceID: Guid)
    var
        BETFNCalculationHeader: Record "BET FN Calculation Header";
        BETFNCalculationLine: Record "BET FN Calculation Line";
        BETFNPriceMgtDetailLine: Record "BET FN Price Mgt Detail Line";
        BETFNPriceMgtHeader: Record "BET FN Price Mgt Header";
        BETFNRetailActionAssigned: Record "BET FN Retail Action Assigned";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PageManagement: Codeunit "Page Management";
    begin
        case SourceType of
            SourceType::" ":
                exit;
            // [price-management]
            SourceType::"Price Management":
                if BETFNPriceMgtDetailLine.GetBySystemId(SourceID) then begin
                    BETFNPriceMgtHeader.Get(BETFNPriceMgtDetailLine."Document No.");
                    PageManagement.PageRun(BETFNPriceMgtHeader);
                    exit;
                end;
            // [core-data-creation]
            SourceType::"Purchase Order":
                if PurchaseLine.GetBySystemId(SourceID) then begin
                    PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.");
                    PageManagement.PageRun(PurchaseHeader);
                    exit;
                end;
            // [retail-action]
            SourceType::"Retail Action":
                if BETFNRetailActionAssigned.GetBySystemId(SourceID) then
                    exit;
            // [calculation]
            SourceType::Calculation:
                if BETFNCalculationLine.GetBySystemId(SourceID) then begin
                    BETFNCalculationHeader.Get(BETFNCalculationLine."No.");
                    PageManagement.PageRun(BETFNCalculationHeader);
                end;
            else
                OnLookupBETFNPriceListSourceType(SourceType, SourceID);
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfCurrencyBelongsToCustPrGroup(var PriceListHeader: Record "Price List Header"; var xPriceListHeader: Record "Price List Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnLookupBETFNPriceListSourceType(SourceType: Enum "BET FN Price List Source Type"; SourceID: Guid)
    begin
    end;


}

