namespace BeTerna.Fashion.Inventory.Availability;

using Microsoft.Warehouse.Document;

using BeTerna.Fashion.Inventory.Availability.Entry;

/// <summary>
/// This codeunit contains general functions to calculate the availability values
/// </summary>
codeunit 5138730 "Avail Calc Gen Function"
{
    Access = Public;

    /// <summary>
    /// Calculates the calendar week for a given date.
    /// </summary>
    /// <param name="Date"></param>
    /// <returns></returns>
    internal procedure GetCalendarWeek(Date: Date): Code[4]
    var
        BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
        Year: Code[2];
        Week: Code[2];
    begin
        if Date = 0D then
            exit('')
        else begin
            Year := CopyStr(BETFNEDIMgt.PadStringfromLeft(CopyStr(Format(Date2DWY(Date, 3)), 3, 4), '0', MaxStrLen(Year)), 1, MaxStrLen(Year));
            Week := CopyStr(BETFNEDIMgt.PadStringfromLeft(Format(Date2DWY(Date, 2)), '0', MaxStrLen(Week)), 1, MaxStrLen(Week));
            exit(Year + Week);
        end;
    end;

    /// <summary>
    /// Calculates the warehouse shipment quantity for the given item and location
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CompanyName"></param>
    /// <param name="SourceType"></param>
    /// <param name="SourceSubtype"></param>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    /// <returns></returns>
    internal procedure GetWarehouseShipmentQty(AvailabilityEntry: Record "Availability Entry";
                                               LocationCode: Code[10];
                                               CompanyName: Text[30];
                                               SourceType: Integer;
                                               SourceSubtype: Integer;
                                               StartDate: Date;
                                               EndDate: Date): Decimal
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.ChangeCompany(CompanyName);
        if SourceType <> 0 then
            WarehouseShipmentLine.SetRange("Source Type", SourceType);
        if SourceSubtype <> 0 then
            WarehouseShipmentLine.SetRange("Source Subtype", SourceSubtype);
        WarehouseShipmentLine.SetRange("Item No.", AvailabilityEntry."Item No.");
        if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
            WarehouseShipmentLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
        else begin
            if AvailabilityEntry.Colour <> '' then
                WarehouseShipmentLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
            if AvailabilityEntry."Size Run" <> '' then
                WarehouseShipmentLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
        end;
        WarehouseShipmentLine.SetRange("Location Code", LocationCode);

        case true of
            (StartDate <> 0D) and (EndDate <> 0D):
                WarehouseShipmentLine.SetRange("BET FN Shpt Date (Source No.)", StartDate, EndDate);
            (StartDate = 0D) and (EndDate <> 0D):
                WarehouseShipmentLine.SetRange("BET FN Shpt Date (Source No.)", 0D, EndDate);
            (StartDate <> 0D) and (EndDate = 0D):
                WarehouseShipmentLine.SetFilter("BET FN Shpt Date (Source No.)", '%1..', StartDate);
        end;

        OnGetWarehouseShipmentQty_BeforeCalcSums(AvailabilityEntry, WarehouseShipmentLine);

        WarehouseShipmentLine.CalcSums("Qty. Outstanding (Base)");
        exit(WarehouseShipmentLine."Qty. Outstanding (Base)");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnGetWarehouseShipmentQty_BeforeCalcSums(AvailabilityEntry: Record "Availability Entry"; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;
}
