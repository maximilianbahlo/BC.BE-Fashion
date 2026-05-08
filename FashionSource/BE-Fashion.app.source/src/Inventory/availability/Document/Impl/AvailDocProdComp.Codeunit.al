namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Manufacturing.Document;
using Microsoft.Sales.Document;

codeunit 5232632 "Avail Doc Prod Comp" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
        tabledata "Prod. Order Component" = r;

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
                                                         Location.FieldNo("BET FN Avail LocGr Prod Ingred"));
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
        ProdOrderComponent: Record "Prod. Order Component";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            ProdOrderComponent.Reset();
            ProdOrderComponent.ChangeCompany(AttachedToCompanyList.Get(i));
            ProdOrderComponent.SetFilter(Status, '%1|%2', ProdOrderComponent.Status::"Firm Planned", ProdOrderComponent.Status::Released);
            ProdOrderComponent.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                ProdOrderComponent.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    ProdOrderComponent.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    ProdOrderComponent.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            ProdOrderComponent.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    ProdOrderComponent.SetRange("Due Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    ProdOrderComponent.SetRange("Due Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    ProdOrderComponent.SetFilter("Due Date", '%1..', StartDate);
            end;

            RecordVariant := ProdOrderComponent;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            ProdOrderComponent := RecordVariant;

            ProdOrderComponent.CalcSums("Remaining Qty. (Base)");
            Quantity += ProdOrderComponent."Remaining Qty. (Base)";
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
        ProdOrderComponent: Record "Prod. Order Component";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            ProdOrderComponent.Reset();
            ProdOrderComponent.ChangeCompany(AttachedToCompanyList.Get(i));
            ProdOrderComponent.SetCurrentKey(Status, "Item No.", "Variant Code", "Location Code", "Due Date");
            ProdOrderComponent.SetFilter(Status, '%1|%2', ProdOrderComponent.Status::"Firm Planned", ProdOrderComponent.Status::Released);
            ProdOrderComponent.SetRange("Item No.", AvailabilityEntry."Item No.");
            ProdOrderComponent.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            ProdOrderComponent.SetRange("Location Code", LocationCodeList.Get(i));
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    ProdOrderComponent.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        ProdOrderComponent.SetRange("Due Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        ProdOrderComponent.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        ProdOrderComponent.SetFilter("Due Date", '%1..', AvailabilityEntry."Start Date");
                end;

            ProdOrderComponent.SetFilter("Remaining Quantity", '>0');

            RecordVariant := ProdOrderComponent;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            ProdOrderComponent := RecordVariant;

            if ProdOrderComponent.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Production Order Component");
                    AvailabilityDocumentAssigned.SetRange("Document No.", ProdOrderComponent."Prod. Order No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", ProdOrderComponent."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", ProdOrderComponent."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, ProdOrderComponent."Due Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", ProdOrderComponent."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Production Order Component";
                        AvailabilityDocumentAssigned."Document No." := ProdOrderComponent."Prod. Order No.";
                        AvailabilityDocumentAssigned."Location Code" := ProdOrderComponent."Location Code";
                        AvailabilityDocumentAssigned.Date := ProdOrderComponent."Due Date";
                        AvailabilityDocumentAssigned."Item No." := ProdOrderComponent."Item No.";
                        AvailabilityDocumentAssigned.Colour := ProdOrderComponent."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := ProdOrderComponent."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := ProdOrderComponent."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := ProdOrderComponent."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := ProdOrderComponent."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := ProdOrderComponent."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := ProdOrderComponent.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := ProdOrderComponent."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := ProdOrderComponent."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := ProdOrderComponent."Remaining Qty. (Base)";

                        RecordVariant := ProdOrderComponent;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        ProdOrderComponent := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += ProdOrderComponent.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += ProdOrderComponent."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += ProdOrderComponent."Remaining Quantity";

                        RecordVariant := ProdOrderComponent;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        ProdOrderComponent := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until ProdOrderComponent.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        ProdOrderComponent: Record "Prod. Order Component";
        PageID: Integer;
    begin
        PageID := Page::"Prod. Order Components";
        AvailabilityDocumentAssigned := RecordVariant;

        ProdOrderComponent.Reset();
        ProdOrderComponent.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        ProdOrderComponent.SetCurrentKey("Prod. Order No.", "Prod. Order Line No.", "Line No.", Status);
        ProdOrderComponent.SetRange("Prod. Order No.", AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, ProdOrderComponent))
        else
            Page.Run(PageID, ProdOrderComponent);
    end;
}