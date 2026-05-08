namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;

codeunit 5232635 "Avail Doc Purchase" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Sales Line" = r;

    var
        LocationDictionary: Dictionary of [Integer, List of [Text]];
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
    begin
        AvailabilityDocumentHelper.SetLocationDictionary(LocationDictionary,
                                                         CompanyName,
                                                         LocationCode,
                                                         Location.FieldNo("BET FN Available Loc Gr Purch"));

        exit(LocationDictionary);
    end;

    procedure GetLocationInformation(): Dictionary of [Integer, List of [Text]]
    begin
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
        PurchaseLine: Record "Purchase Line";
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            PurchaseLine.Reset();
            PurchaseLine.ChangeCompany(AttachedToCompanyList.Get(i));
            PurchaseLine.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", SalesLine."No.");
            PurchaseLine.SetRange("BET FN Colour", SalesLine."BET FN Colour");
            PurchaseLine.SetRange("BET FN Size Run", SalesLine."BET FN Size Run");
            if PlanAvailabilityDate <> 0D then
                PurchaseLine.SetRange("Expected Receipt Date", CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments), CalcDate('<-CW-1D>', PlanAvailabilityDate))
            else
                PurchaseLine.SetFilter("Expected Receipt Date", '%1..', CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments));
            PurchaseLine.SetFilter("Outstanding Quantity", '>0');
            PurchaseLine.SetRange("Location Code", LocationCodeList.Get(i));

            RecordVariant := PurchaseLine;
            AvailDocumentEventBridge.OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine, RecordVariant);
            PurchaseLine := RecordVariant;

            PurchaseLine.SetLoadFields("Expected Receipt Date");
            if PurchaseLine.FindSet(false) then
                repeat
                    AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine,
                                                                      CalcDate('<+CW-2D>', PurchaseLine."Expected Receipt Date"),
                                                                      false,
                                                                      false,
                                                                      false,
                                                                      '',
                                                                      AvailabilityEntry,
                                                                      NextEntryNo);
                until PurchaseLine.Next() = 0;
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
        PurchaseLine: Record "Purchase Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            PurchaseLine.Reset();
            PurchaseLine.ChangeCompany(AttachedToCompanyList.Get(i));
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange("Type", PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                PurchaseLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    PurchaseLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    PurchaseLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            PurchaseLine.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    PurchaseLine.SetRange("Expected Receipt Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    PurchaseLine.SetRange("Expected Receipt Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    PurchaseLine.SetFilter("Expected Receipt Date", '%1..', StartDate);
            end;

            RecordVariant := PurchaseLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            PurchaseLine := RecordVariant;

            PurchaseLine.CalcSums("Outstanding Qty. (Base)");
            Quantity += PurchaseLine."Outstanding Qty. (Base)";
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
        PurchaseLine: Record "Purchase Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            PurchaseLine.Reset();
            PurchaseLine.ChangeCompany(AttachedToCompanyList.Get(i));
            PurchaseLine.SetCurrentKey(Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Expected Receipt Date");
            PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
            PurchaseLine.SetRange("Type", PurchaseLine.Type::Item);
            PurchaseLine.SetRange("No.", AvailabilityEntry."Item No.");
            PurchaseLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            PurchaseLine.SetRange("Location Code", LocationCodeList.Get(i));
            // For overdue orders, the filter on Expected Receipt Date must be handled separately
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    PurchaseLine.SetRange("Expected Receipt Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        PurchaseLine.SetRange("Expected Receipt Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        PurchaseLine.SetRange("Expected Receipt Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        PurchaseLine.SetFilter("Expected Receipt Date", '%1..', AvailabilityEntry."Start Date");
                end;

            PurchaseLine.SetFilter("Outstanding Quantity", '>0');

            RecordVariant := PurchaseLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            PurchaseLine := RecordVariant;

            if PurchaseLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Purchase Order");
                    AvailabilityDocumentAssigned.SetRange("Document No.", PurchaseLine."Document No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", PurchaseLine."No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", PurchaseLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, PurchaseLine."Expected Receipt Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", PurchaseLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Purchase Order";
                        AvailabilityDocumentAssigned."Document No." := PurchaseLine."Document No.";
                        AvailabilityDocumentAssigned."Sell-to/Buy-from" := PurchaseLine."Buy-from Vendor No.";
                        AvailabilityDocumentAssigned."Location Code" := PurchaseLine."Location Code";
                        AvailabilityDocumentAssigned.Date := PurchaseLine."Expected Receipt Date";
                        AvailabilityDocumentAssigned."Item No." := PurchaseLine."No.";
                        AvailabilityDocumentAssigned."Item No. 2" := PurchaseLine."BET FN No 2";
                        AvailabilityDocumentAssigned.Colour := PurchaseLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := PurchaseLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := PurchaseLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := PurchaseLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := PurchaseLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := PurchaseLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := PurchaseLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := PurchaseLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := PurchaseLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := PurchaseLine."Outstanding Qty. (Base)";

                        RecordVariant := PurchaseLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        PurchaseLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += PurchaseLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += PurchaseLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += PurchaseLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += PurchaseLine."Outstanding Qty. (Base)";

                        RecordVariant := PurchaseLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        PurchaseLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until PurchaseLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        PurchaseHeader: Record "Purchase Header";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Purchase Order";

        PurchaseHeader.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, PurchaseHeader))
        else
            Page.Run(PageID, PurchaseHeader);
    end;
}
