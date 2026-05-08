namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Manufacturing.Document;
using Microsoft.Sales.Document;

codeunit 5407610 "Avail Doc Production" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
        tabledata "Prod. Order Line" = r,
        tabledata "Production Order" = r,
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
                                                         Location.FieldNo("BET FN Avail Loc Gr Prod Model"));

        exit(LocationDictionary);
    end;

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
    var
        Location: Record Location;
        ProdOrderLine: Record "Prod. Order Line";
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            ProdOrderLine.Reset();
            ProdOrderLine.ChangeCompany(AttachedToCompanyList.Get(i));
            ProdOrderLine.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date");
            ProdOrderLine.SetFilter(Status, '%1|%2', ProdOrderLine.Status::"Firm Planned", ProdOrderLine.Status::Released);
            ProdOrderLine.SetRange("Item No.", SalesLine."No.");
            ProdOrderLine.SetRange("BET FN Colour", SalesLine."BET FN Colour");
            ProdOrderLine.SetRange("BET FN Size Run", SalesLine."BET FN Size Run");
            if PlanAvailabilityDate <> 0D then
                ProdOrderLine.SetRange("Due Date", CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments), CalcDate('<-CW-1D>', PlanAvailabilityDate))
            else
                ProdOrderLine.SetFilter("Due Date", '%1..', CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments));
            ProdOrderLine.SetFilter("Remaining Quantity", '>0');
            ProdOrderLine.SetRange("Location Code", LocationCodeList.Get(i));

            RecordVariant := ProdOrderLine;
            AvailDocumentEventBridge.OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine, RecordVariant);
            ProdOrderLine := RecordVariant;

            ProdOrderLine.SetLoadFields("Due Date");
            if ProdOrderLine.FindSet(false) then
                repeat
                    AvailabilityEntryMgt.CollectAvailabilityDate(
                        SalesLine, CalcDate('<+CW-2D>', ProdOrderLine."Due Date"),
                        false,
                        false,
                        false,
                        '',
                        AvailabilityEntry,
                        NextEntryNo
                    );
                until ProdOrderLine.Next() = 0;
        end;
    end;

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
        ProdOrderLine: Record "Prod. Order Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            ProdOrderLine.Reset();
            ProdOrderLine.ChangeCompany(AttachedToCompanyList.Get(i));
            ProdOrderLine.SetFilter(Status, '%1|%2', ProdOrderLine.Status::"Firm Planned", ProdOrderLine.Status::Released);
            ProdOrderLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                ProdOrderLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    ProdOrderLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    ProdOrderLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            ProdOrderLine.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    ProdOrderLine.SetRange("Due Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    ProdOrderLine.SetRange("Due Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    ProdOrderLine.SetFilter("Due Date", '%1..', StartDate);
            end;

            RecordVariant := ProdOrderLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            ProdOrderLine := RecordVariant;

            ProdOrderLine.CalcSums("Remaining Qty. (Base)");
            Quantity += ProdOrderLine."Remaining Qty. (Base)";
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
        ProdOrderLine: Record "Prod. Order Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            ProdOrderLine.Reset();
            ProdOrderLine.ChangeCompany(AttachedToCompanyList.Get(i));
            ProdOrderLine.SetCurrentKey(Status, "Item No.", "Variant Code", "Location Code", "Due Date");
            ProdOrderLine.SetFilter(Status, '%1|%2', ProdOrderLine.Status::"Firm Planned", ProdOrderLine.Status::Released);
            ProdOrderLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            ProdOrderLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            ProdOrderLine.SetRange("Location Code", LocationCodeList.Get(i));
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    ProdOrderLine.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        ProdOrderLine.SetRange("Due Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        ProdOrderLine.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        ProdOrderLine.SetFilter("Due Date", '%1..', AvailabilityEntry."Start Date");
                end;

            ProdOrderLine.SetFilter("Remaining Quantity", '>0');

            RecordVariant := ProdOrderLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            ProdOrderLine := RecordVariant;

            if ProdOrderLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Production Order");
                    AvailabilityDocumentAssigned.SetRange("Document No.", ProdOrderLine."Prod. Order No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", ProdOrderLine."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", ProdOrderLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, ProdOrderLine."Due Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", ProdOrderLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Production Order";
                        AvailabilityDocumentAssigned."Document No." := ProdOrderLine."Prod. Order No.";
                        AvailabilityDocumentAssigned."Location Code" := ProdOrderLine."Location Code";
                        AvailabilityDocumentAssigned.Date := ProdOrderLine."Due Date";
                        AvailabilityDocumentAssigned."Item No." := ProdOrderLine."Item No.";
                        AvailabilityDocumentAssigned.Colour := ProdOrderLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := ProdOrderLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := ProdOrderLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := ProdOrderLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := ProdOrderLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := ProdOrderLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := ProdOrderLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := ProdOrderLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := ProdOrderLine."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := ProdOrderLine."Remaining Qty. (Base)";

                        RecordVariant := ProdOrderLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        ProdOrderLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += ProdOrderLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += ProdOrderLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += ProdOrderLine."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += ProdOrderLine."Remaining Qty. (Base)";

                        RecordVariant := ProdOrderLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        ProdOrderLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until ProdOrderLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        ProductionOrder: Record "Production Order";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Production Order List";

        ProductionOrder.Reset();
        ProductionOrder.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        ProductionOrder.SetCurrentKey("No.", Status);
        ProductionOrder.SetRange("No.", AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, ProductionOrder))
        else
            Page.Run(PageID, ProductionOrder);
    end;
}