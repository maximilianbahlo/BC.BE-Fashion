namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Assembly.Document;
using Microsoft.Inventory.Location;
using Microsoft.Sales.Document;

codeunit 5232658 "Avail Doc Assemb Ingr" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Assembly Line" = r,
        tabledata "Availability Document Assigned" = rim;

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
                                                         Location.FieldNo("BET FN Avail Loc Gr Ingred"));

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
        AssemblyLine: Record "Assembly Line";
        Location: Record Location;
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            AssemblyLine.Reset();
            AssemblyLine.ChangeCompany(AttachedToCompanyList.Get(i));
            AssemblyLine.SetRange("Document Type", AssemblyLine."Document Type"::Order);
            AssemblyLine.SetRange(Type, AssemblyLine.Type::Item);
            AssemblyLine.SetRange("No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                AssemblyLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    AssemblyLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    AssemblyLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            AssemblyLine.SetRange("Location Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    AssemblyLine.SetRange("Due Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    AssemblyLine.SetRange("Due Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    AssemblyLine.SetFilter("Due Date", '%1..', StartDate);
            end;

            RecordVariant := AssemblyLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            AssemblyLine := RecordVariant;

            AssemblyLine.CalcSums("Remaining Quantity (Base)");
            Quantity += AssemblyLine."Remaining Quantity (Base)";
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
        AssemblyLine: Record "Assembly Line";
        Location: Record Location;
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            AssemblyLine.Reset();
            AssemblyLine.ChangeCompany(AttachedToCompanyList.Get(i));
            AssemblyLine.SetCurrentKey("Document Type", Type, "No.", "Variant Code", "Location Code", "Due Date");
            AssemblyLine.SetRange("Document Type", AssemblyLine."Document Type"::Order);
            AssemblyLine.SetRange("Type", AssemblyLine.Type::Item);
            AssemblyLine.SetRange("No.", AvailabilityEntry."Item No.");
            AssemblyLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");
            AssemblyLine.SetRange("Location Code", LocationCodeList.Get(i));
            case true of
                (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                    AssemblyLine.SetRange("Due Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                    AssemblyLine.SetRange("Due Date", 0D, AvailabilityEntry."End Date");
                (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                    AssemblyLine.SetFilter("Due Date", '%1..', AvailabilityEntry."Start Date");
            end;

            AssemblyLine.SetFilter("Remaining Quantity", '>0');

            RecordVariant := AssemblyLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            AssemblyLine := RecordVariant;

            if AssemblyLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Assembly Neg. Adjmt.");
                    AvailabilityDocumentAssigned.SetRange("Document No.", AssemblyLine."Document No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", AssemblyLine."No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", AssemblyLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, AssemblyLine."Due Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", AssemblyLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Assembly Neg. Adjmt.";
                        AvailabilityDocumentAssigned."Document No." := AssemblyLine."Document No.";
                        AvailabilityDocumentAssigned."Location Code" := AssemblyLine."Location Code";
                        AvailabilityDocumentAssigned.Date := AssemblyLine."Due Date";
                        AvailabilityDocumentAssigned."Item No." := AssemblyLine."No.";
                        AvailabilityDocumentAssigned."Item No. 2" := AssemblyLine."BET FN Item No 2";
                        AvailabilityDocumentAssigned.Colour := AssemblyLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := AssemblyLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := AssemblyLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := AssemblyLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := AssemblyLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := AssemblyLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := AssemblyLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := AssemblyLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := AssemblyLine."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := AssemblyLine."Remaining Quantity (Base)";

                        RecordVariant := AssemblyLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        AssemblyLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += AssemblyLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += AssemblyLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += AssemblyLine."Remaining Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += AssemblyLine."Remaining Quantity (Base)";

                        RecordVariant := AssemblyLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        AssemblyLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until AssemblyLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        TempAvailabilityDocumentAssigned: Record "Availability Document Assigned" temporary;
        AssemblyLine: Record "Assembly Line";
    begin
        TempAvailabilityDocumentAssigned := RecordVariant;

        AssemblyLine.ChangeCompany(TempAvailabilityDocumentAssigned."Company Name");
        AssemblyLine.SetRange("Document Type", AssemblyLine."Document Type"::Order);
        AssemblyLine.SetRange("Document No.", TempAvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> TempAvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, TempAvailabilityDocumentAssigned."Company Name", ObjectType::Page, Page::"Assembly Lines", AssemblyLine))
        else
            Page.Run(Page::"Assembly Lines", AssemblyLine);
    end;
}
