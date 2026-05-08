namespace BeTerna.Fashion.Inventory.Availability.Document;

using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232639 "Avail Doc Advice" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata "BET FN Advice Header" = r,
        tabledata "BET FN Advice Line" = r,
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
                                                                 Location.FieldNo("BET FN Available Loc Gr Purch"));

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
        BETFNAdviceLine: Record "BET FN Advice Line";
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            BETFNAdviceLine.Reset();
            BETFNAdviceLine.ChangeCompany(AttachedToCompanyList.Get(i));
            BETFNAdviceLine.SetCurrentKey("Item No.", Colour, "Size Run", "Expected Receipt Date", "Location Code", Size);
            BETFNAdviceLine.SetRange("Item No.", SalesLine."No.");
            BETFNAdviceLine.SetRange(Colour, SalesLine."BET FN Colour");
            BETFNAdviceLine.SetRange("Size Run", SalesLine."BET FN Size Run");
            if PlanAvailabilityDate <> 0D then
                BETFNAdviceLine.SetRange("Expected Receipt Date", CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments), CalcDate('<-CW-1D>', PlanAvailabilityDate))
            else
                BETFNAdviceLine.SetFilter("Expected Receipt Date", '%1..', CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments));
            BETFNAdviceLine.SetFilter("Outstanding Quantity", '>0');
            BETFNAdviceLine.SetRange("Location Code", LocationCodeList.Get(i));

            RecordVariant := BETFNAdviceLine;
            AvailDocumentEventBridge.OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine, RecordVariant);
            BETFNAdviceLine := RecordVariant;

            BETFNAdviceLine.SetLoadFields("Expected Receipt Date");
            if BETFNAdviceLine.FindSet(false) then
                repeat
                    AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine,
                                                                      CalcDate('<+CW-2D>', BETFNAdviceLine."Expected Receipt Date"),
                                                                      false,
                                                                      false,
                                                                      false,
                                                                      '',
                                                                      AvailabilityEntry,
                                                                      NextEntryNo);
                until BETFNAdviceLine.Next() = 0;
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
        BETFNAdviceLine: Record "BET FN Advice Line";
        Location: Record Location;
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            BETFNAdviceLine.Reset();
            BETFNAdviceLine.ChangeCompany(AttachedToCompanyList.Get(i));
            BETFNAdviceLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                BETFNAdviceLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    BETFNAdviceLine.SetRange(Colour, AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    BETFNAdviceLine.SetRange("Size Run", AvailabilityEntry."Size Run");
            end;
            BETFNAdviceLine.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    BETFNAdviceLine.SetRange("Expected Receipt Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    BETFNAdviceLine.SetRange("Expected Receipt Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    BETFNAdviceLine.SetFilter("Expected Receipt Date", '%1..', StartDate);
            end;

            RecordVariant := BETFNAdviceLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            BETFNAdviceLine := RecordVariant;

            BETFNAdviceLine.CalcSums("Outstanding Quantity (Base)");
            Quantity += BETFNAdviceLine."Outstanding Quantity (Base)";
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
        BETFNAdviceHeader: Record "BET FN Advice Header";
        TempBETFNAdviceHeader: Record "BET FN Advice Header" temporary;
        BETFNAdviceLine: Record "BET FN Advice Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            BETFNAdviceLine.Reset();
            BETFNAdviceLine.ChangeCompany(AttachedToCompanyList.Get(i));
            BETFNAdviceLine.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Expected Receipt Date", "Ignore in Availability");
            BETFNAdviceLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            BETFNAdviceLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            BETFNAdviceLine.SetRange("Location Code", LocationCodeList.Get(i));
            // For overdue advices, the filter on "Expected Receipt Date" must be treated separately
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    BETFNAdviceLine.SetRange("Expected Receipt Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        BETFNAdviceLine.SetRange("Expected Receipt Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        BETFNAdviceLine.SetRange("Expected Receipt Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        BETFNAdviceLine.SetFilter("Expected Receipt Date", '%1..', AvailabilityEntry."Start Date");
                end;

            BETFNAdviceLine.SetFilter("Outstanding Quantity", '>0');

            RecordVariant := BETFNAdviceLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            BETFNAdviceLine := RecordVariant;

            if BETFNAdviceLine.FindSet(false) then
                repeat
                    if not TempBETFNAdviceHeader.Get(BETFNAdviceLine."Document No.") then begin
                        BETFNAdviceHeader.ChangeCompany(AttachedToCompanyList.Get(i));
                        BETFNAdviceHeader.Get(BETFNAdviceLine."Document No.");

                        TempBETFNAdviceHeader.Init();
                        TempBETFNAdviceHeader := BETFNAdviceHeader;
                        TempBETFNAdviceHeader.Insert();
                    end;

                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::Advice);
                    AvailabilityDocumentAssigned.SetRange("Document No.", BETFNAdviceLine."Document No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", BETFNAdviceLine."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", BETFNAdviceLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, BETFNAdviceLine."Expected Receipt Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", BETFNAdviceLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::Advice;
                        AvailabilityDocumentAssigned."Document No." := BETFNAdviceLine."Document No.";

                        AvailabilityDocumentAssigned."Sell-to/Buy-from" := TempBETFNAdviceHeader."Buy-from Vendor No.";
                        AvailabilityDocumentAssigned."Location Code" := BETFNAdviceLine."Location Code";
                        AvailabilityDocumentAssigned.Date := BETFNAdviceLine."Expected Receipt Date";
                        AvailabilityDocumentAssigned."Item No." := BETFNAdviceLine."Item No.";
                        AvailabilityDocumentAssigned."Item No. 2" := BETFNAdviceLine."Item No. 2";
                        AvailabilityDocumentAssigned.Colour := BETFNAdviceLine.Colour;
                        AvailabilityDocumentAssigned."Size Run" := BETFNAdviceLine."Size Run";
                        AvailabilityDocumentAssigned.Size := BETFNAdviceLine."Size";
                        AvailabilityDocumentAssigned."Variant Code" := BETFNAdviceLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := BETFNAdviceLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := BETFNAdviceLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := BETFNAdviceLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := BETFNAdviceLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := BETFNAdviceLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := BETFNAdviceLine."Outstanding Quantity (Base)";

                        RecordVariant := BETFNAdviceLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        BETFNAdviceLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += BETFNAdviceLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += BETFNAdviceLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += BETFNAdviceLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += BETFNAdviceLine."Outstanding Quantity (Base)";

                        RecordVariant := BETFNAdviceLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        BETFNAdviceLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until BETFNAdviceLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        BETFNAdviceHeader: Record "BET FN Advice Header";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"BET FN Advice";

        BETFNAdviceHeader.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        BETFNAdviceHeader.Get(AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, BETFNAdviceHeader))
        else
            Page.Run(PageID, BETFNAdviceHeader);
    end;
}
