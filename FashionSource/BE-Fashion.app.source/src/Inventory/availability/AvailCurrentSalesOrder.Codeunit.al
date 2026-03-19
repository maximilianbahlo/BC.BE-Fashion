namespace BeTerna.Fashion.Inventory.Availability.Matrix;

using Microsoft.Sales.Document;
using Microsoft.Warehouse.Document;

using BeTerna.Fashion.Inventory.Availability.Entry;

/// <summary>
/// [availability]
/// This codeunit contains functions to calculate the availability values for sales
/// </summary>
codeunit 5232535 "Avail CurrentSalesOrder"
{
    Access = Public;

    /// <summary>
    /// Calculates the current sales order quantity for a given item.
    /// </summary>
    /// <param name="SalesLine"></param>
    /// <param name="AvailabilityEntry_Variant"></param>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    /// <returns></returns>
    internal procedure GetCurrentSalesOrderQty(SalesLine: Record "Sales Line";
                                               AvailabilityEntry_Variant: Record "Availability Entry";
                                               StartDate: Date;
                                               EndDate: Date): Decimal
    var
        SalesLineLocal: Record "Sales Line";
        SalesOrderQty: Decimal;
        WhseShptQty: Decimal;
    begin
        if SalesLine."Document No." = '' then
            exit(0);

        SalesLineLocal.Reset();
        SalesLineLocal.SetRange("Document Type", SalesLineLocal."Document Type"::Order);
        SalesLineLocal.SetRange("Document No.", SalesLine."Document No.");
        SalesLineLocal.SetRange("Type", SalesLineLocal.Type::Item);
        SalesLineLocal.SetRange("No.", AvailabilityEntry_Variant."Item No.");
        if (AvailabilityEntry_Variant."Variant Code" <> '') and (not AvailabilityEntry_Variant."Non Variant") then
            SalesLineLocal.SetRange("Variant Code", AvailabilityEntry_Variant."Variant Code")
        else begin
            if AvailabilityEntry_Variant.Colour <> '' then
                SalesLineLocal.SetRange("BET FN Colour", AvailabilityEntry_Variant.Colour);
            if AvailabilityEntry_Variant."Size Run" <> '' then
                SalesLineLocal.SetRange("BET FN Size Run", AvailabilityEntry_Variant."Size Run");
        end;
        SalesLineLocal.SetRange("Location Code", AvailabilityEntry_Variant."Location Code");

        case true of
            (StartDate <> 0D) and (EndDate <> 0D):
                SalesLine.SetRange("Shipment Date", StartDate, EndDate);
            (StartDate = 0D) and (EndDate <> 0D):
                SalesLine.SetRange("Shipment Date", 0D, EndDate);
            (StartDate <> 0D) and (EndDate = 0D):
                SalesLine.SetFilter("Shipment Date", '%1..', StartDate);
        end;

        SalesLineLocal.CalcSums("Outstanding Qty. (Base)");
        SalesOrderQty := SalesLineLocal."Outstanding Qty. (Base)";

        //Warenausgangsmenge wird wieder abgezogen, da alle WAs bereits in der Sofortverfügbarkeit betrachtet wurden und damit diese in der Verfügbarkeitsberechnung nicht doppelt berücksichtigt wird.
        WhseShptQty := GetWarehouseShipmentCurrentSalesOrderQty(AvailabilityEntry_Variant, SalesLine, AvailabilityEntry_Variant."Start Date", AvailabilityEntry_Variant."End Date");

        exit(SalesOrderQty - WhseShptQty);
    end;

    /// <summary>
    /// Calculates the warehouse shipment quantity for the current sales order for a given item.
    /// </summary>
    /// <param name="AvailabilityEntry_Variant"></param>
    /// <param name="SalesLine"></param>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    /// <returns></returns>
    internal procedure GetWarehouseShipmentCurrentSalesOrderQty(AvailabilityEntry_Variant: Record "Availability Entry";
                                                                SalesLine: Record "Sales Line";
                                                                StartDate: Date;
                                                                EndDate: Date): Decimal
    var
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine.SetRange("Source Subtype", SalesLine."Document Type".AsInteger());
        WarehouseShipmentLine.SetRange("Source No.", SalesLine."Document No.");
        WarehouseShipmentLine.SetRange("Item No.", AvailabilityEntry_Variant."Item No.");
        if (AvailabilityEntry_Variant."Variant Code" <> '') and (not AvailabilityEntry_Variant."Non Variant") then
            WarehouseShipmentLine.SetRange("Variant Code", AvailabilityEntry_Variant."Variant Code")
        else begin
            if AvailabilityEntry_Variant.Colour <> '' then
                WarehouseShipmentLine.SetRange("BET FN Colour", AvailabilityEntry_Variant.Colour);
            if AvailabilityEntry_Variant."Size Run" <> '' then
                WarehouseShipmentLine.SetRange("BET FN Size Run", AvailabilityEntry_Variant."Size Run");
        end;
        WarehouseShipmentLine.SetRange("Location Code", SalesLine."Location Code");

        case true of
            (StartDate <> 0D) and (EndDate <> 0D):
                WarehouseShipmentLine.SetRange("BET FN Shpt Date (Source No.)", StartDate, EndDate);
            (StartDate = 0D) and (EndDate <> 0D):
                WarehouseShipmentLine.SetRange("BET FN Shpt Date (Source No.)", 0D, EndDate);
            (StartDate <> 0D) and (EndDate = 0D):
                WarehouseShipmentLine.SetFilter("BET FN Shpt Date (Source No.)", '%1..', StartDate);
        end;

        WarehouseShipmentLine.CalcSums("Qty. Outstanding (Base)");
        exit(WarehouseShipmentLine."Qty. Outstanding (Base)");
    end;
}
