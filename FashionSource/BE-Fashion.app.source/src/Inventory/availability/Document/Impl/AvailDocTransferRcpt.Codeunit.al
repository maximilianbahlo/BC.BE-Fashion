namespace BeTerna.Fashion.Inventory.Availability.Document;
using BeTerna.Fashion.Inventory.Availability.Entry;
using Microsoft.Inventory.Location;
using Microsoft.Inventory.Transfer;
using Microsoft.Sales.Document;

codeunit 5232654 "Avail Doc Transfer Rcpt" implements "I Availability Document Calculation"
{
    Access = Internal;
    Permissions =
        tabledata "Availability Document Assigned" = rim,
        tabledata "Availability Entry" = r,
        tabledata Location = r,
        tabledata "Sales Line" = r,
        tabledata "Transfer Header" = r,
        tabledata "Transfer Line" = r;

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
                                                         Location.FieldNo("BET FN Avail Loc Gr Pos Trans"));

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
        TransferLine: Record "Transfer Line";
        AvailabilityEntryMgt: Codeunit "Availability Entry Mgt";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            TransferLine.Reset();
            TransferLine.ChangeCompany(AttachedToCompanyList.Get(i));
            TransferLine.SetCurrentKey("Transfer-to Code", "Receipt Date", "Item No.", "Variant Code");
            TransferLine.SetRange("Item No.", SalesLine."No.");
            TransferLine.SetRange("BET FN Colour", SalesLine."BET FN Colour");
            TransferLine.SetRange("BET FN Size Run", SalesLine."BET FN Size Run");
            if PlanAvailabilityDate <> 0D then
                TransferLine.SetRange("Receipt Date", CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments), CalcDate('<-CW-1D>', PlanAvailabilityDate))
            else
                TransferLine.SetFilter("Receipt Date", '%1..', CalcDate('<+CW+1D>', DateForOverduePositiveAdjustments));
            TransferLine.SetFilter("Outstanding Quantity", '>0');
            TransferLine.SetRange("Transfer-to Code", LocationCodeList.Get(i));

            RecordVariant := TransferLine;
            AvailDocumentEventBridge.OnCalcDocumentDate_OnBeforeDocumentFindSet(SalesLine, RecordVariant);
            TransferLine := RecordVariant;

            TransferLine.SetLoadFields("Receipt Date");
            if TransferLine.FindSet(false) then
                repeat
                    AvailabilityEntryMgt.CollectAvailabilityDate(SalesLine,
                                                                      CalcDate('<+CW-2D>', TransferLine."Receipt Date"),
                                                                      false,
                                                                      false,
                                                                      false,
                                                                      '',
                                                                      AvailabilityEntry,
                                                                      NextEntryNo);
                until TransferLine.Next() = 0;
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
        TransferLine: Record "Transfer Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        Quantity: Decimal;
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin
            TransferLine.Reset();
            TransferLine.ChangeCompany(AttachedToCompanyList.Get(i));
            TransferLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            if (AvailabilityEntry."Variant Code" <> '') and (not AvailabilityEntry."Non Variant") then
                TransferLine.SetRange("Variant Code", AvailabilityEntry."Variant Code")
            else begin
                if AvailabilityEntry.Colour <> '' then
                    TransferLine.SetRange("BET FN Colour", AvailabilityEntry.Colour);
                if AvailabilityEntry."Size Run" <> '' then
                    TransferLine.SetRange("BET FN Size Run", AvailabilityEntry."Size Run");
            end;
            TransferLine.SetRange("Transfer-to Code", LocationCodeList.Get(i));

            case true of
                (StartDate <> 0D) and (EndDate <> 0D):
                    TransferLine.SetRange("Receipt Date", StartDate, EndDate);
                (StartDate = 0D) and (EndDate <> 0D):
                    TransferLine.SetRange("Receipt Date", 0D, EndDate);
                (StartDate <> 0D) and (EndDate = 0D):
                    TransferLine.SetFilter("Receipt Date", '%1..', StartDate);
            end;

            RecordVariant := TransferLine;
            AvailDocumentEventBridge.OnCalcDocumentQty_OnBeforeCalcSums(AvailabilityEntry, RecordVariant);
            TransferLine := RecordVariant;

            TransferLine.CalcSums("Outstanding Qty. (Base)");
            Quantity += TransferLine."Outstanding Qty. (Base)";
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
        TransferLine: Record "Transfer Line";
        AvailDocumentEventBridge: Codeunit "Avail Document Event Bridge";
        RecordVariant: Variant;
    begin
        LocationCodeList := LocationInformationDictionary.Get(Location.FieldNo(Code));
        AttachedToCompanyList := LocationInformationDictionary.Get(Location.FieldNo("BET FN Attached To Company"));

        for i := 1 to LocationCodeList.Count() do begin

            TransferLine.Reset();
            TransferLine.ChangeCompany(AttachedToCompanyList.Get(i));
            TransferLine.SetCurrentKey("Transfer-to Code", Status, "Derived From Line No.", "Item No.", "Variant Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Receipt Date", "In-Transit Code");
            TransferLine.SetRange("Transfer-to Code", LocationCodeList.Get(i));
            if AvailabilityEntry."Incl. Overdue Pos. Adjmts." then begin
                if AvailabilityEntry."End Date" <> 0D then
                    TransferLine.SetRange("Receipt Date", 0D, AvailabilityEntry."End Date");
            end else
                case true of
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" <> 0D):
                        TransferLine.SetRange("Receipt Date", AvailabilityEntry."Start Date", AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" = 0D) and (AvailabilityEntry."End Date" <> 0D):
                        TransferLine.SetRange("Receipt Date", 0D, AvailabilityEntry."End Date");
                    (AvailabilityEntry."Start Date" <> 0D) and (AvailabilityEntry."End Date" = 0D):
                        TransferLine.SetFilter("Receipt Date", '%1..', AvailabilityEntry."Start Date");
                end;
            TransferLine.SetRange("Item No.", AvailabilityEntry."Item No.");
            TransferLine.SetRange("Variant Code", AvailabilityEntry."Variant Code");

            TransferLine.SetFilter("Outstanding Quantity", '>0');

            RecordVariant := TransferLine;
            AvailDocumentEventBridge.OnGetDocuments_OnBeforeDocumentFindSet(AvailabilityEntry, RecordVariant);
            TransferLine := RecordVariant;

            if TransferLine.FindSet(false) then
                repeat
                    AvailabilityDocumentAssigned.Reset();
                    AvailabilityDocumentAssigned.SetRange("Document Type", AvailabilityDocumentAssigned."Document Type"::"Transfer Rcpt.");
                    AvailabilityDocumentAssigned.SetRange("Document No.", TransferLine."Document No.");
                    AvailabilityDocumentAssigned.SetRange("Item No.", TransferLine."Item No.");
                    AvailabilityDocumentAssigned.SetRange("Variant Code", TransferLine."Variant Code");
                    AvailabilityDocumentAssigned.SetRange(Date, TransferLine."Receipt Date");
                    AvailabilityDocumentAssigned.SetRange("Unit of Measure", TransferLine."Unit of Measure Code");
                    if not AvailabilityDocumentAssigned.FindFirst() then begin
                        AvailabilityDocumentAssigned.Init();
                        AvailabilityDocumentAssigned."Entry No." := NextEntryNo;
                        NextEntryNo += 1;
                        if AttachedToCompanyList.Get(i) <> '' then
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(AttachedToCompanyList.Get(i), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"))
                        else
                            AvailabilityDocumentAssigned."Company Name" := CopyStr(CompanyName(), 1, MaxStrLen(AvailabilityDocumentAssigned."Company Name"));
                        AvailabilityDocumentAssigned."Document Type" := AvailabilityDocumentAssigned."Document Type"::"Transfer Rcpt.";
                        AvailabilityDocumentAssigned."Location Code" := TransferLine."Transfer-to Code";
                        AvailabilityDocumentAssigned.Date := TransferLine."Receipt Date";
                        AvailabilityDocumentAssigned."Document No." := TransferLine."Document No.";
                        AvailabilityDocumentAssigned."Item No." := TransferLine."Item No.";
                        AvailabilityDocumentAssigned."Item No. 2" := TransferLine."BET FN Item No 2";
                        AvailabilityDocumentAssigned.Colour := TransferLine."BET FN Colour";
                        AvailabilityDocumentAssigned."Size Run" := TransferLine."BET FN Size Run";
                        AvailabilityDocumentAssigned.Size := TransferLine."BET FN Size";
                        AvailabilityDocumentAssigned."Variant Code" := TransferLine."Variant Code";
                        AvailabilityDocumentAssigned."Unit of Measure" := TransferLine."Unit of Measure Code";
                        AvailabilityDocumentAssigned."Qty. per Unit of Measure" := TransferLine."Qty. per Unit of Measure";
                        AvailabilityDocumentAssigned."Unit of Measure (Base)" := AvailabilityEntry."Unit of Measure";
                        AvailabilityDocumentAssigned.Quantity := TransferLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" := TransferLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" := TransferLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" := TransferLine."Outstanding Qty. (Base)";

                        RecordVariant := TransferLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedInsert(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        TransferLine := RecordVariant;

                        AvailabilityDocumentAssigned.Insert();
                    end else begin
                        AvailabilityDocumentAssigned.Quantity += TransferLine.Quantity;
                        AvailabilityDocumentAssigned."Quantity (Base)" += TransferLine."Quantity (Base)";
                        AvailabilityDocumentAssigned."Outstanding Quantity" += TransferLine."Outstanding Quantity";
                        AvailabilityDocumentAssigned."Outstanding Quantity (Base)" += TransferLine."Outstanding Qty. (Base)";

                        RecordVariant := TransferLine;
                        AvailDocumentEventBridge.OnGetDocuments_OnBeforeAvailabilityDocumentAssignedModify(AvailabilityEntry, RecordVariant, AvailabilityDocumentAssigned);
                        TransferLine := RecordVariant;

                        AvailabilityDocumentAssigned.Modify();
                    end;
                until TransferLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Opens the page for the document.
    /// </summary>
    /// <param name="RecordVariant"></param>
    procedure OpenPage(RecordVariant: Variant)
    var
        AvailabilityDocumentAssigned: Record "Availability Document Assigned";
        TransferHeader: Record "Transfer Header";
        PageID: Integer;
    begin
        AvailabilityDocumentAssigned := RecordVariant;
        PageID := Page::"Transfer Order";

        TransferHeader.ChangeCompany(AvailabilityDocumentAssigned."Company Name");
        TransferHeader.Get(AvailabilityDocumentAssigned."Document No.");

        if CompanyName() <> AvailabilityDocumentAssigned."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, AvailabilityDocumentAssigned."Company Name", ObjectType::Page, PageID, TransferHeader))
        else
            Page.Run(PageID, TransferHeader);
    end;
}
