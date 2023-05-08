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
    [Obsolete('#25124 replaced by SalesLineShowWarning2', '21.4.')]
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
        IsHandled_PT := true; // skip cronus
        IsWarning := true;

        if SalesLine_PT."Drop Shipment" then begin
            IsWarning := false;
            exit;
        end;
        if SalesLine_PT.IsNonInventoriableItem() then begin
            IsWarning := false;
            exit;
        end;
        if SalesLine_PT.FullQtyIsForAsmToOrder() then begin
            IsWarning := false;
            exit;
        end;
        if not ItemCheckAvail_LC.ShowWarningForThisItem(SalesLine_PT."No.") then begin
            IsWarning := false;
            exit;
        end;

        Clear(AvailableToPromise_LC);

        OldItemNetChange := 0;
        OldSalesLine := SalesLine_PT;
        if OldSalesLine.Find() then begin // Find previous quantity within Check-Avail. Period
            CompanyInfo.Get();
            LookAheadDate :=
                AvailableToPromise_LC.GetForwardPeriodEndDate(CompanyInfo."Check-Avail. Period Calc.", CompanyInfo."Check-Avail. Time Bucket", SalesLine_PT."Shipment Date");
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
        exit(
            ItemCheckAvail_LC.ShowWarning(
            SalesLine_PT."No.",
            SalesLine_PT."Variant Code",
            SalesLine_PT."Location Code",
            SalesLine_PT."Unit of Measure Code",
            SalesLine_PT."Qty. per Unit of Measure",
            -SalesLine_PT."Outstanding Quantity",
            OldItemNetChange,
            SalesLine_PT."Shipment Date",
            OldSalesLine."Shipment Date"));
    end;

    /// <summary>
    /// Replace cronus warning with fashion warning.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="OldSalesLine"></param>
    /// <param name="IsWarning"></param>
    /// <param name="IsHandled"></param>
    procedure SalesLineShowWarning2(SalesLine: Record "Sales Line"; OldSalesLine: Record "Sales Line"; var IsWarning: Boolean; var IsHandled: Boolean)
    var
        BETFNItemJnlLineFuncs2: Codeunit "BET FN Item Jnl Line Funcs 2";
    begin
        IsHandled := true;
        BETFNItemJnlLineFuncs2.CheckSalesLineAvailability_FN(SalesLine, OldSalesLine, true);
    end;

}
