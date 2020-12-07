/// <summary>
/// [availability]
/// Modules: 
/// </summary>
codeunit 5079218 "BET FN Item Check Available FN"
{

    /// <summary>
    /// Replaces SalesLineShowWarning() from cod 311 "Item-Check Avail."
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <returns></returns>
    procedure SalesLineShowWarning(SalesLine_PT: Record "Sales Line"; var IsWarning: Boolean; var IsHandled_PT: Boolean): Boolean
    var
        CompanyInfo: Record "Company Information";
        OldSalesLine: Record "Sales Line";
        AvailableToPromise_LC: Codeunit "Available to Promise";
        ItemJnlLineFunctions_LC: Codeunit "BET FN Item Jnl Line Funcs 2";
        ItemCheckAvail_LC: Codeunit "Item-Check Avail.";
        LookAheadDate: Date;
        NewItemNetResChange: Decimal;
        OldItemNetChange: Decimal;
        OldItemNetResChange: Decimal;
    begin
        IsHandled_PT := true;
        IsWarning := true; // skip cronus

        if SalesLine_PT."Drop Shipment" then
            exit(false);
        if SalesLine_PT.IsNonInventoriableItem() then
            exit(false);
        if SalesLine_PT.FullQtyIsForAsmToOrder() then
            exit(false);
        if not ItemCheckAvail_LC.ShowWarningForThisItem(SalesLine_PT."No.") then
            exit(false);

        Clear(AvailableToPromise_LC);

        OldItemNetChange := 0;
        OldSalesLine := SalesLine_PT;
        if OldSalesLine.Find() then begin // Find previous quantity within Check-Avail. Period
            CompanyInfo.Get();
            LookAheadDate :=
              AvailableToPromise_LC.GetLookAheadPeriodEndDate(
                CompanyInfo."Check-Avail. Period Calc.", CompanyInfo."Check-Avail. Time Bucket", SalesLine_PT."Shipment Date");
            if (OldSalesLine."Document Type" = OldSalesLine."Document Type"::Order) and
               (OldSalesLine."No." = SalesLine_PT."No.") and
               (OldSalesLine."Variant Code" = SalesLine_PT."Variant Code") and
               (OldSalesLine."Location Code" = SalesLine_PT."Location Code") and
               (OldSalesLine."Bin Code" = SalesLine_PT."Bin Code") and
               not OldSalesLine."Drop Shipment" and
               (OldSalesLine."Shipment Date" <= LookAheadDate)
            then
                if OldSalesLine."Shipment Date" > SalesLine_PT."Shipment Date" then
                    AvailableToPromise_LC.SetChangedSalesLine(OldSalesLine)
                else begin
                    OldItemNetChange := -OldSalesLine."Outstanding Qty. (Base)";
                    OldSalesLine.CalcFields("Reserved Qty. (Base)");
                    OldItemNetResChange := -OldSalesLine."Reserved Qty. (Base)";
                end;
        end;

        NewItemNetResChange := -(SalesLine_PT."Qty. to Asm. to Order (Base)" - OldSalesLine.QtyBaseOnATO());

        ItemJnlLineFunctions_LC.CheckSalesLineAvailability_FN(SalesLine_PT, OldSalesLine, true);
    end;

}
