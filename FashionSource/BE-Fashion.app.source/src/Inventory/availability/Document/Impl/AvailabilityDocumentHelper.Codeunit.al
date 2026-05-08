namespace BeTerna.Fashion.Inventory.Availability.Document;

using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Ledger;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Ledger;

codeunit 5232680 "Availability Document Helper"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Entry" = r,
        tabledata "BET FN Location Assigned" = r,
        tabledata "BET FN Zone Assigned" = r,
        tabledata "Item Ledger Entry" = r,
        tabledata Location = r,
        tabledata "Warehouse Entry" = r;

    var
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        GlobalCompanyName: Text[30];
        RecordVariant: Variant;

    #region Location Information
    /// <summary>
    /// Sets the location dictionary based on the provided parameters.
    /// </summary>
    /// <param name="LocationDictionary"></param>
    /// <param name="CompanyName"></param>
    /// <param name="LocationCode"></param>
    /// <param name="LocationGroupFieldNo"></param>
    internal procedure SetLocationDictionary(var LocationDictionary: Dictionary of [Integer, List of [Text]];
                                             CompanyName: Text[30];
                                             LocationCode: Code[10];
                                             LocationGroupFieldNo: Integer)
    var
        Location: Record Location;
        LocationLoop: Record Location;
        BETFNLocationAssigned: Record "BET FN Location Assigned";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        LocationCodeList: List of [Text];
        AttachedToCompanyList: List of [Text];
        AvailabeInventoryZoneGroupList: List of [Text];
    begin
        LocationDictionary.Remove(Location.FieldNo(Code));
        LocationDictionary.Remove(Location.FieldNo("BET FN Attached To Company"));
        LocationDictionary.Remove(Location.FieldNo("BET FN Available Invt Zn Gr"));

        LocationCodeList.RemoveRange(1, LocationCodeList.Count());
        AttachedToCompanyList.RemoveRange(1, AttachedToCompanyList.Count());
        AvailabeInventoryZoneGroupList.RemoveRange(1, AvailabeInventoryZoneGroupList.Count());

        LocationLoop.ChangeCompany(CompanyName);
        LocationLoop.Get(LocationCode);
        //if LocationLoop.Find('-') then
        //    repeat
        RecordRef.GetTable(LocationLoop);
        FieldRef := RecordRef.Field(LocationGroupFieldNo);

        if Format(FieldRef.Value()) <> '' then begin
            BETFNLocationAssigned.Reset();
            BETFNLocationAssigned.ChangeCompany(CompanyName);
            BETFNLocationAssigned.SetRange("Location Group Code", FieldRef.Value());
            if BETFNLocationAssigned.Find('-') then
                repeat
                    Location.Get(BETFNLocationAssigned."Location Code");
                    LocationCodeList.Add(Location.Code);
                    AttachedToCompanyList.Add(Location."BET FN Attached To Company");
                    AvailabeInventoryZoneGroupList.Add(Location."BET FN Available Invt Zn Gr");
                until BETFNLocationAssigned.Next() = 0
            else begin
                LocationCodeList.Add(LocationLoop.Code);
                AttachedToCompanyList.Add(LocationLoop."BET FN Attached To Company");
                AvailabeInventoryZoneGroupList.Add(LocationLoop."BET FN Available Invt Zn Gr");
            end;
        end else begin
            LocationCodeList.Add(LocationLoop.Code);
            AttachedToCompanyList.Add(LocationLoop."BET FN Attached To Company");
            AvailabeInventoryZoneGroupList.Add(LocationLoop."BET FN Available Invt Zn Gr");
        end;
        //  until LocationLoop.Next() = 0;

        LocationDictionary.Add(Location.FieldNo(Code), LocationCodeList);
        LocationDictionary.Add(Location.FieldNo("BET FN Attached To Company"), AttachedToCompanyList);
        LocationDictionary.Add(Location.FieldNo("BET FN Available Invt Zn Gr"), AvailabeInventoryZoneGroupList);
    end;

    /// <summary>
    /// Sets the current company name for availability calculation.
    /// </summary>
    /// <param name="SalesLine"></param>
    internal procedure SetCurrentCompany(SalesLine: Record "Sales Line")
    var
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
    begin
        BETFNICDropShippingMgt.SetCompanyNameForAvailCalc(SalesLine, GlobalCompanyName);
    end;

    /// <summary>
    /// Gets the current company name for availability calculation.
    /// </summary>
    /// <returns></returns>
    internal procedure GetCurrentCompany(): Text[30]
    begin
        exit(GlobalCompanyName);
    end;
    #endregion

    #region Item Ledger
    internal procedure SetZoneList(var ZoneList: List of [Code[10]]; LocationCode: Code[10]; CompanyName: Text[30]; ZoneGroup: Code[10])
    var
        BETFNZoneAssigned: Record "BET FN Zone Assigned";
    begin
        Clear(ZoneList);

        BETFNZoneAssigned.Reset();
        BETFNZoneAssigned.ChangeCompany(CompanyName);
        BETFNZoneAssigned.SetRange("Location Code", LocationCode);
        BETFNZoneAssigned.SetRange("Zone Group", ZoneGroup);
        if BETFNZoneAssigned.Find('-') then
            repeat
                ZoneList.Add(BETFNZoneAssigned."Zone Code");
            until BETFNZoneAssigned.Next() = 0;
    end;

    /// <summary>
    /// Calculates the item ledger entry quantity for the given item and location.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CompanyName"></param>
    /// <returns></returns>
    internal procedure GetItemLedgerEntryQty(AvailabilityEntry: Record "Availability Entry";
                                             LocationCode: Code[20];
                                             CompanyName: Text[30]): Decimal
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry.Reset();
        ItemLedgerEntry.ChangeCompany(CompanyName);
        ItemLedgerEntry.SetRange("Item No.", AvailabilityEntry."Item No.");
        if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
            ItemLedgerEntry.SetRange("Variant Code", AvailabilityEntry."Variant Code")
        else begin
            if AvailabilityEntry.Colour <> '' then
                ItemLedgerEntry.SetRange("BET FN Colour", AvailabilityEntry.Colour);
            if AvailabilityEntry."Size Run" <> '' then
                ItemLedgerEntry.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
        end;

        ItemLedgerEntry.SetRange("Location Code", LocationCode);

        RecordVariant := ItemLedgerEntry;
        AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
        ItemLedgerEntry := RecordVariant;

        ItemLedgerEntry.CalcSums(Quantity);
        exit(ItemLedgerEntry.Quantity);
    end;

    /// <summary>
    /// Calculates the warehouse entry quantity for the given item and zone list.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="ZoneList"></param>
    /// <param name="LocationCode"></param>
    /// <param name="CompanyName"></param>
    /// <returns></returns>
    internal procedure GetWarehouseEntryQty(AvailabilityEntry: Record "Availability Entry";
                                            var ZoneList: List of [Code[10]];
                                            LocationCode: Code[10];
                                            CompanyName: Text[30]): Decimal
    var
        WarehouseEntry: Record "Warehouse Entry";
        WarehouseEntryQty: Decimal;
        ItemLedgerEntryQty: Decimal;
        i: Integer;
    begin
        if ZoneList.Count() = 0 then
            exit(0);

        for i := 1 to ZoneList.Count() do begin
            WarehouseEntry.Reset();
            WarehouseEntry.ChangeCompany(CompanyName);
            WarehouseEntry.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                WarehouseEntry.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    WarehouseEntry.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    WarehouseEntry.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            WarehouseEntry.SetRange("Location Code", LocationCode);
            WarehouseEntry.SetRange("Zone Code", ZoneList.Get(i));

            RecordVariant := WarehouseEntry;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            WarehouseEntry := RecordVariant;

            WarehouseEntry.CalcSums("Qty. (Base)");
            WarehouseEntryQty += WarehouseEntry."Qty. (Base)";
        end;

        ItemLedgerEntryQty := GetItemLedgerEntryQty(AvailabilityEntry, LocationCode, CompanyName);

        if ItemLedgerEntryQty < WarehouseEntryQty then
            exit(ItemLedgerEntryQty)
        else
            exit(WarehouseEntryQty);
    end;
    #endregion

}