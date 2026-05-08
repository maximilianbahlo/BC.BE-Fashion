namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Assembly.Document;

using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232657 "Avail Doc Assemb Item" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Assembly Header" = r,
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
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
                                                         Location.FieldNo("BET FN Available Loc Gr Mdl"));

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
        AssemblyHeader: Record "Assembly Header";
        Location: Record Location;
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            AssemblyHeader.Reset();
            AssemblyHeader.ChangeCompany(AttachedToCompanyList.Get(i));
            AssemblyHeader.SetCurrentKey("Document Type", "Item No.", "Variant Code", "Location Code", "Due Date");
            AssemblyHeader.SetRange("Item No.", SalesLine."No.");
            AssemblyHeader.SetRange("BET FN Colour", SalesLine."BET FN Colour");
            AssemblyHeader.SetRange("BET FN Size Run", SalesLine."BET FN Size Run");
            if PlanAvailabilityDate <> 0D then
                AssemblyHeader.SetRange("Due Date", CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments), CalcDate('<-CW-1D>', PlanAvailabilityDate))
            else
                AssemblyHeader.SetFilter("Due Date", '%1..', CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments));
            AssemblyHeader.SetFilter("Remaining Quantity", '>0');
            AssemblyHeader.SetRange("Location Code", LocationCodeList.Get(i));

            RecordVariant := AssemblyHeader;
            AvailDocumentEventBridge.OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine, RecordVariant);
            AssemblyHeader := RecordVariant;

            AssemblyHeader.SetLoadFields("Due Date");
            if AssemblyHeader.FindSet(false) then
                repeat
                    AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine,
                                                                      CalcDate('<+CW-2D>', AssemblyHeader."Due Date"),
                                                                      false,
                                                                      false,
                                                                      false,
                                                                      '',
                                                                      AvailabilityEntry,
                                                                      NextEntryNo);
                until AssemblyHeader.Next() = 0;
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
        AssemblyHeader: Record "Assembly Header";
        Location: Record Location;
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            AssemblyHeader.Reset();
            AssemblyHeader.ChangeCompany(AttachedToCompanyList.Get(i));
            AssemblyHeader.SetRange("Document Type", AssemblyHeader."Document Type"::Order);
            AssemblyHeader.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                AssemblyHeader.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    AssemblyHeader.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    AssemblyHeader.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            AssemblyHeader.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    AssemblyHeader.SetRange("Due Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    AssemblyHeader.SetRange("Due Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    AssemblyHeader.SetFilter("Due Date", '%1..', StartDate);
            end;

            RecordVariant := AssemblyHeader;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            AssemblyHeader := RecordVariant;

            AssemblyHeader.CalcSums("Remaining Quantity (Base)");
            Quantity += AssemblyHeader."Remaining Quantity (Base)";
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
        AssemblyHeader: Record "Assembly Header";
        Location: Record Location;
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            AssemblyHeader.Reset();
            AssemblyHeader.ChangeCompany(AttachedToCompanyList.Get(i));
            AssemblyHeader.SetCurrentKey("Document Type", "Item No.", "Variant Code", "Location Code", "Due Date");
            AssemblyHeader.SetRange("Document Type", AssemblyHeader."Document Type"::Order);
            AssemblyHeader.SetRange("Item No.", AvailabilityEntry."Item No.");
            AssemblyHeader.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            AssemblyHeader.SetRange("Location Code", LocationCodeList.Get(i));
            // Bei überfälligen Montageköpfen muss der Filter auf "Expected Receipt Date" separat behandelt werden
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    AssemblyHeader.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        AssemblyHeader.SetRange("Due Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        AssemblyHeader.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        AssemblyHeader.SetFilter("Due Date", '%1..', AvailabilityEntry."Start Date");
                end;

            AssemblyHeader.SetFilter("Remaining Quantity", '>0');

            RecordVariant := AssemblyHeader;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            AssemblyHeader := RecordVariant;

            if AssemblyHeader.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Assembly Pos. Adjmt.");
                    AvailabilityDocumentAssigned.SetRange("Document No.", AssemblyHeader."No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", AssemblyHeader."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", AssemblyHeader."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, AssemblyHeader."Due Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", AssemblyHeader."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::Advice;
                        AvailabilityDocumentAssigned."Document No." := AssemblyHeader."No.";

                        AvailabilityDocumentAssigned."Location Code" := AssemblyHeader."Location Code";
                        AvailabilityDocumentAssigned.Date := AssemblyHeader."Due Date";
                        AvailabilityDocumentAssigned."Item No." := AssemblyHeader."Item No.";
                        AvailabilityDocumentAssigned."Item No. 2" := AssemblyHeader."BET FN Item No 2";
                        AvailabilityDocumentAssigned.Colour := AssemblyHeader."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := AssemblyHeader."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := AssemblyHeader."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := AssemblyHeader."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := AssemblyHeader."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := AssemblyHeader."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := AssemblyHeader.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := AssemblyHeader."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := AssemblyHeader."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := AssemblyHeader."Remaining Quantity (Base)";

                        RecordVariant := AssemblyHeader;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        AssemblyHeader := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += AssemblyHeader.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += AssemblyHeader."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += AssemblyHeader."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += AssemblyHeader."Remaining Quantity (Base)";

                        RecordVariant := AssemblyHeader;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        AssemblyHeader := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until AssemblyHeader.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        AssemblyHeader: Record "Assembly Header";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Assembly Order";

        AssemblyHeader.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        AssemblyHeader.Get(AssemblyHeader."Document Type"::Order, AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, AssemblyHeader))
        else
            Page.Run(PageID, AssemblyHeader);
    end;
}
