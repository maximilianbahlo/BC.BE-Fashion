namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232663 "Avail Doc Sales Order" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r;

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
    procedure CalcDocumentQty(AvailabilityEntry: Record "Availability Entry";
                              LocationInformationDictionary: Dictionary of [Integer, List of [Text]];
                              StartDate: Date;
                              EndDate: Date): Decimal
    var
        Location: Record Location;
        SalesLine: Record "Sales Line";
        AvailCalcGenFunction: Codeunit "Avail Calc Gen Function";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        SalesOrderQty: Decimal;
        WhseShptQty: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            SalesLine.Reset();
            SalesLine.ChangeCompany(AttachedToCompanyList.Get(i));
            SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
            SalesLine.SetRange("Type", SalesLine.Type::Item);
            SalesLine.SetRange("No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                SalesLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    SalesLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    SalesLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            SalesLine.SetRange("Location Code", LocationCodeList.Get(i));
            SalesLine.SetRange("BET FN Block Order", false);

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    SalesLine.SetRange("Shipment Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    SalesLine.SetRange("Shipment Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    SalesLine.SetFilter("Shipment Date", '%1..', StartDate);
            end;

            RecordVariant := SalesLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            SalesLine := RecordVariant;

            SalesLine.CalcSums("Outstanding Qty. (Base)");
            SalesOrderQty := SalesLine."Outstanding Qty. (Base)";

            WhseShptQty := AvailCalcGenFunction.GetWarehouseShipmentQty(AvailabilityEntry,
                                                                            CopyStr(LocationCodeList.Get(i), 1, MaxStrLen(Location.Code)),
                                                                            CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(Location."BET FN Attached To Company")),
                                                                            Database::"Sales Line",
                                                                            1,
                                                                            StartDate,
                                                                            EndDate);

            Quantity += SalesOrderQty - WhseShptQty;
        end;

        exit(Quantity);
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
        SalesLine: Record "Sales Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            SalesLine.Reset();
            SalesLine.ChangeCompany(AttachedToCompanyList.Get(i));
            SalesLine.SetCurrentKey(Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Shipment Date");
            SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
            SalesLine.SetRange("Type", SalesLine.Type::Item);
            SalesLine.SetRange("No.", AvailabilityEntry."Item No.");
            SalesLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            SalesLine.SetRange("Location Code", LocationCodeList.Get(i));
            SalesLine.SetRange("BET FN Block Order", false);
            case true of
                (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                    SalesLine.SetRange("Shipment Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                    SalesLine.SetRange("Shipment Date", 0D, AvailabilityEntry."End Date");
                (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                    SalesLine.SetFilter("Shipment Date", '%1..', AvailabilityEntry."Start Date");
            end;

            SalesLine.SetFilter("Outstanding Quantity", '>0');

            RecordVariant := SalesLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            SalesLine := RecordVariant;

            SalesLine.SetAutoCalcFields("Whse. Outstanding Qty.", "Whse. Outstanding Qty. (Base)");
            if SalesLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Sales Order");
                    AvailabilityDocumentAssigned.SetRange("Document No.", SalesLine."Document No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", SalesLine."No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", SalesLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, SalesLine."Shipment Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", SalesLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Sales Order";
                        AvailabilityDocumentAssigned."Document No." := SalesLine."Document No.";
                        AvailabilityDocumentAssigned."Sell-to/Buy-from" := SalesLine."Sell-to Customer No.";
                        AvailabilityDocumentAssigned."Location Code" := SalesLine."Location Code";
                        AvailabilityDocumentAssigned.Date := SalesLine."Shipment Date";
                        AvailabilityDocumentAssigned."Item No." := SalesLine."No.";
                        AvailabilityDocumentAssigned."Item No. 2" := SalesLine."BET FN No 2";
                        AvailabilityDocumentAssigned.Colour := SalesLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := SalesLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := SalesLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := SalesLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := SalesLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := SalesLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := SalesLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := SalesLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := SalesLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := SalesLine."Outstanding Qty. (Base)";
                        AvailabilityDocumentAssigned."Quantity in Whse. Shpt." := SalesLine."Whse. Outstanding Qty.";
                        AvailabilityDocumentAssigned."Quantity in Whse. Shpt. (Base)" := SalesLine."Whse. Outstanding Qty. (Base)";

                        RecordVariant := SalesLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        SalesLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += SalesLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += SalesLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += SalesLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += SalesLine."Outstanding Qty. (Base)";
                        AvailabilityDocumentAssigned."Quantity in Whse. Shpt." += SalesLine."Whse. Outstanding Qty.";
                        AvailabilityDocumentAssigned."Quantity in Whse. Shpt. (Base)" += SalesLine."Whse. Outstanding Qty. (Base)";

                        RecordVariant := SalesLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        SalesLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until SalesLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        TempAvailabilityDocumentAssigned: Record "Availability Document Assigned" temporary;
        SalesHeader: Record "Sales Header";
        PageID: Integer;
    begin
        TempAvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Sales Order";

        SalesHeader.ChangeCompany(TempAvailabilityDocumentAssigned."Company Name");
        SalesHeader.Get(SalesHeader."Document Type"::Order, TempAvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> TempAvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, TempAvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, SalesHeader))
        else
            Page.Run(PageID, SalesHeader);
    end;
}
