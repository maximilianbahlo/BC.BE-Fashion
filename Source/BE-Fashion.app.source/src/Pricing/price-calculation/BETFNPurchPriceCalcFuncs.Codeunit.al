/// <summary>
/// [cronus-object-functions]
/// Modules: [fn-core] [price-calculation]
/// </summary>
codeunit 5079238 "BET FN Purch Price Calc Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Vendor Oversizes" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = r;

    /// <summary>
    /// SkipPurchPriceCalculation.
    /// </summary>
    /// <param name="PurchaseHeader">Record "Purchase Header".</param>
    /// <param name="PurchaseLine">VAR Record "Purchase Line".</param>
    /// <param name="CalledByFieldNo">Integer.</param>
    /// <param name="CallingFieldNo">Integer.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure SkipPurchPriceCalculation(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line"; CalledByFieldNo: Integer; CallingFieldNo: Integer; var IsHandled: Boolean)
    var
        BETFNPurchaseLineFlags: Codeunit "BET FN Purchase Line Flags";
    begin
        if BETFNPurchaseLineFlags.GetFashNoPriceActualizing() then
            IsHandled := true;
    end;

    /// <summary>
    /// Set "total discount" and skip discount finding.
    /// </summary>
    /// <param name="TempPriceListLine">current temp price list line</param>
    /// <param name="CurrLineWithPrice">current sales line</param>
    /// <returns>true if discount from header is used.</returns>
    procedure SetTotalDiscountOnPurchaseLineV16(var TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface "Line With Price"): Boolean
    var
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Header: Variant;
        Line: Variant;
    begin
        if (CurrLineWithPrice.GetTableNo() = Database::"Purchase Line") then begin
            CurrLineWithPrice.GetLine(Header, Line);
            PurchaseLine := Line;
            PurchaseHeader := Header;
            if (PurchaseHeader."BET FN Total Discount Pctg" <> 0) then begin
                PurchaseLine."Line Discount %" := PurchaseHeader."BET FN Total Discount Pctg";
                Line := PurchaseLine;
                CurrLineWithPrice.SetLine(Enum::"Price Type"::Purchase, Line);
                exit(true);
            end;
        end;
        exit(false);
    end;

    /// <summary>
    /// Add vendor surcharges to purchase price.
    /// </summary>
    /// <param name="TempPriceListLine">best price line</param>
    /// <param name="CurrLineWithPrice"></param>
    /// <returns>true if price has been modified</returns>
    procedure VendorOversizeSurchargeV16(var TempPriceListLine: Record "Price List Line" temporary; var CurrLineWithPrice: Interface "Line With Price"): Boolean
    var
        BETFNVendorOversizes: Record "BET FN Vendor Oversizes";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        Header: Variant;
        Line: Variant;
    begin
        if (CurrLineWithPrice.GetTableNo() = Database::"Purchase Line") then begin
            CurrLineWithPrice.GetLine(Header, Line);
            PurchaseLine := Line;
            PurchaseHeader := Header;
            if (PurchaseLine."BET FN Size Run" <> '') and (PurchaseLine."BET FN Size" <> '') then begin
                BETFNVendorOversizes.SetRange("Vendor No.", PurchaseLine."Buy-from Vendor No.");
                BETFNVendorOversizes.SetRange("Size Run", PurchaseLine."BET FN Size Run");
                BETFNVendorOversizes.SetRange(Size, PurchaseLine."BET FN Size");
                BETFNVendorOversizes.SetFilter("Oversize Charge %", '>0');
                if BETFNVendorOversizes.FindFirst() then
                    TempPriceListLine."Direct Unit Cost" := TempPriceListLine."Direct Unit Cost" * (1 + BETFNVendorOversizes."Oversize Charge %" / 100);
                exit(true);
            end;
        end;
        exit(false);
    end;
}
