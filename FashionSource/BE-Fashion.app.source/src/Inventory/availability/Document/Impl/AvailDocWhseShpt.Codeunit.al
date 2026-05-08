namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;
using Microsoft.Warehouse.Document;
codeunit 5232669 "Avail Doc Whse Shpt" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
        tabledata "Warehouse Shipment Header" = r,
        tabledata "Warehouse Shipment Line" = r;

    var
        i: Integer;
        AttachedToCompanyList: List of [Text];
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
                                                         Location.FieldNo("BET FN Available Loc Gr Sales"));
        exit(LocationDictionary);
    end;

#pragma warning disable AA0150
    /// <summary>
    /// Calculates the document date for the availability entry.
    /// </summary>
    /// <param name="AvailabilityEntry"></param>
    /// <param name="NextEntryNo"></param>
    /// <param name="SalesLine"></param>
    /// <param name="LocationInformationDictionary"></param>
    /// <param name="DateForOverduePositiveAdjustments"></param>
    /// <param name="PlanAvailabilityDate"></param>
    /// <returns></returns>
    procedure CalcDocumentDate(var AvailabilityEntry: Record "Availability Entry";
                               var NextEntryNo: Integer;
                               SalesLine: Record "Sales Line";
                               LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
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
    procedure CalcDocumentQty(AvailabilityEntry: Record "Availability Entry"; LocationInformationDictionary: Dictionary of [Integer, List of [Text]]; StartDate: Date; EndDate: Date): Decimal
    begin
        // Not needed for this implementation
        exit(0);
    end;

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
    var
        Location: Record Location;
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            WarehouseShipmentLine.Reset();
            WarehouseShipmentLine.ChangeCompany(AttachedToCompanyList.Get(i));
            WarehouseShipmentLine.SetCurrentKey("Item No.", "Location Code", "Variant Code", "Due Date");
            WarehouseShipmentLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            WarehouseShipmentLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            WarehouseShipmentLine.SetRange("Location Code", LocationCodeList.Get(i));
            WarehouseShipmentLine.SetFilter("Qty. Outstanding", '>0');

            RecordVariant := WarehouseShipmentLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            WarehouseShipmentLine := RecordVariant;

            if WarehouseShipmentLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Warehouse Shpmt.");
                    AvailabilityDocumentAssigned.SetRange("Document No.", WarehouseShipmentLine."No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", WarehouseShipmentLine."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", WarehouseShipmentLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, WarehouseShipmentLine."Shipment Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", WarehouseShipmentLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Warehouse Shpmt.";
                        AvailabilityDocumentAssigned."Document No." := WarehouseShipmentLine."No.";
                        AvailabilityDocumentAssigned."Sell-to/Buy-from" := WarehouseShipmentLine."Destination No.";
                        AvailabilityDocumentAssigned."Location Code" := WarehouseShipmentLine."Location Code";
                        AvailabilityDocumentAssigned.Date := WarehouseShipmentLine."Shipment Date";
                        AvailabilityDocumentAssigned."Item No." := WarehouseShipmentLine."Item No.";
                        AvailabilityDocumentAssigned."Item No. 2" := WarehouseShipmentLine."BET FN Item No 2";
                        AvailabilityDocumentAssigned.Colour := WarehouseShipmentLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := WarehouseShipmentLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := WarehouseShipmentLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := WarehouseShipmentLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := WarehouseShipmentLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := WarehouseShipmentLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := WarehouseShipmentLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := WarehouseShipmentLine."Qty. (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := WarehouseShipmentLine."Qty. Outstanding";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := WarehouseShipmentLine."Qty. Outstanding (Base)";

                        RecordVariant := WarehouseShipmentLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        WarehouseShipmentLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += WarehouseShipmentLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += WarehouseShipmentLine."Qty. (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += WarehouseShipmentLine."Qty. Outstanding";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += WarehouseShipmentLine."Qty. Outstanding (Base)";

                        RecordVariant := WarehouseShipmentLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        WarehouseShipmentLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until WarehouseShipmentLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Warehouse Shipment";

        WarehouseShipmentHeader.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        WarehouseShipmentHeader.Get(AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, WarehouseShipmentHeader))
        else
            Page.Run(PageID, WarehouseShipmentHeader);
    end;
}
