namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232665 "Avail Doc Item Ledger" implements "I Availability Document Calculation"
{
    Access = Internal;

    var
        i: Integer;
        ZoneList: List of [Code[10]];
        AttachedToCompanyList: List of [Text];
        AvailabeInventoryZoneGroupList: List of [Text];
        LocationCodeList: List of [Text];

/// <summary>
/// Calculates the location information dictionary for the given location code and company name.
/// </summary>
/// <param name="LocationCode"></param>
/// <param name="CompanyName"></param>
/// <returns></returns>
    procedure CalcLocationInformation(LocationCode: Code[10]; CompanyName: Text[30]): Dictionary of [Integer, List of [Text]]
    var
        Location: Record Location;
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        LocationDictionary: Dictionary of [Integer, List of [Text]];
    begin
        AvailabilityDocumentHelper.SetLocationDictionary(LocationDictionary,
                                                         CompanyName,
                                                         LocationCode,
                                                         Location.FieldNo("BET FN Available Loc Gr Invt"));

        exit(LocationDictionary);
    end;

#pragma warning disable AA0150
    /// <summary>
    /// Calculates the document date for the availability entry.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="NextEntryNo"></param>
    /// <param name="SalesLine"></param>
    /// <param name="LocationInformation"></param>
    /// <param name="DateForOverduePositiveAdjustments"></param>
    /// <param name="PlanAvailabilityDate"></param>
    /// <returns></returns>
    procedure CalcDocumentDate(var AvailabilityEntry: Record "Availability Entry";
                               var NextEntryNo: Integer;
                               SalesLine: Record "Sales Line";
                               LocationInformation: Dictionary of [Integer, List of [Text]];
                               DateForOverduePositiveAdjustments: Date;
                               PlanAvailabilityDate: Date): Boolean
    begin
        ; // Not needed for this implementation
    end;
#pragma warning restore AA0150

    /// <summary>
    /// Calculates the document quantity for the availability entry based on location information.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="LocationInformationDictionary"></param>
    /// <param name="StartDate"></param>
    /// <param name="EndDate"></param>
    /// <returns></returns>
    procedure CalcDocumentQty(AvailabilityEntry: Record "Availability Entry";
                              LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                              StartDate: Date;
                              EndDate: Date): Decimal
    var
        Location: Record Location;
        AvailabilityDocumentHelper: Codeunit "Availability Document Helper";
        Quantity: Decimal;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));
        AvailabeInventoryZoneGroupList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Available Invt Zn Gr"));

        for i := 1 to LocationCodeList.Count() do
            if AvailabeInventoryZoneGroupList.Get(i) <> '' then begin
                AvailabilityDocumentHelper.SetZoneList(ZoneList,
                                                     CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                                                     CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")),
                                                     CopyStr(AvailabeInventoryZoneGroupList.Get(i), 1, MaxStrLen(Location."BET FN Available Loc Gr Invt")));
                Quantity += AvailabilityDocumentHelper.GetWarehouseEntryQty(AvailabilityEntry,
                                                                          ZoneList,
                                                                          CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                                                                          CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")));
            end else
                Quantity += AvailabilityDocumentHelper.GetItemLedgerEntryQty(AvailabilityEntry,
                                                                           CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                                                                           CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")));

        exit(Quantity);
    end;

#pragma warning disable AA0150
    /// <summary>
    /// Gets the document lines for the availability entry.
    /// </summary>
    /// <param name="AvailabilityDocumentAssigned"></param>
    /// <param name="NextEntryNo"></param>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="LocationInformationDictionary"></param>
    procedure GetDocuments(var AvailabilityDocumentAssigned: Record "Availability Document Assigned";
                               var NextEntryNo: Integer;
                               AvailabilityEntry: Record "Availability Entry";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]])
    begin
        ; // Not needed for this implementation
    end;
#pragma warning restore AA0150

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    begin
        ; // Not needed for this implementation
    end;
}
