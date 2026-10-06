namespace BeTerna.Fashion.Purchase.OrderMatrix.Implementation;

using Microsoft.Utilities;
using BeTerna.Fashion.Inventory.Lot.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Document;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.DistributeByWeightStep;
using BeTerna.Fashion.Purchase.OrderMatrix.Interface.PurchaseOrderMatrixSourceType;
using BeTerna.Fashion.Purchase.OrderMatrix.Setup;
using BeTerna.Fashion.Purchase.OrderMatrix.Utility;
using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using Microsoft.Inventory.Location;
using Microsoft.Purchases.Document;
using System.Diagnostics;
using System.Security.User;
using System.Utilities;

codeunit 5618863 "Purchase Order Matrix Mgt"
{
    Access = Public;
    Permissions =
        tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Distribution Entry" = rid,
        tabledata "BET FN Distribution Line Purch" = rm,
        tabledata "BET FN Distribution Hdr Purch" = im,
        tabledata "Change Log Entry" = rid,
        tabledata "Item Distr. Creation Type" = r,
        tabledata "Item Variant" = r,
        tabledata Location = r,
        tabledata "Purchase Header" = rim,
        tabledata "Purchase Line" = rim,
        tabledata "Purchase Order Matrix Entry" = rid,
        tabledata "Purchase Order Matrix Setup" = r,
        tabledata "Purch Matrix Header" = rimd,
        tabledata "Purch Matrix Line" = rid,
        tabledata "Purch Order Matrix Rec Lock" = rid,
        tabledata "User Setup" = r;

    trigger OnRun()
    begin
    end;

    /// <summary>
    /// Initializes a changelog entry if none exists yet.
    /// Used to track changes in the purchase order matrix.
    /// </summary>
    /// <param name="ChangeLogEntry">Changelog entry record to initialize</param>
    procedure WriteChangelog(var ChangeLogEntry: Record "Change Log Entry")
    begin
        ChangeLogEntry.Reset();
        if not ChangeLogEntry.IsEmpty() then
            exit;

        ChangeLogEntry.Init();
        ChangeLogEntry.Insert(true);
    end;

    /// <summary>
    /// Deletes all changelog entries.
    /// </summary>
    /// <param name="ChangeLogEntry">Changelog entry record to clear</param>
    procedure ClearChangelog(var ChangeLogEntry: Record "Change Log Entry")
    begin
        ChangeLogEntry.Reset();
        ChangeLogEntry.DeleteAll(true);
    end;

    /// <summary>
    /// Checks if any changelog entries exist.
    /// </summary>
    /// <param name="ChangeLogEntry">Changelog entry record to check</param>
    /// <returns>True if changelog entries exist, false otherwise</returns>
    procedure CheckChangeLogExist(var ChangeLogEntry: Record "Change Log Entry"): Boolean
    begin
        ChangeLogEntry.Reset();
        exit(not ChangeLogEntry.IsEmpty());
    end;

    /// <summary>
    /// Checks if purchase matrix headers exist for the specified source record.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type (Purchase Header, Purchase Line, etc.)</param>
    /// <param name="VariantRecord">The source record to check (variant type)</param>
    /// <param name="PurchMatrixHeader">Purchase matrix header record that will be filtered</param>
    /// <returns>True if headers exist, false otherwise</returns>
    procedure CheckIfPurchMatrixHeadersExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header"): Boolean
    var
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixHeadersExist(PurchMatrixSourceType, VariantRecord, PurchMatrixHeader);

        OnCheckIfPurchMatrixHeadersExist_AfterSetFilters(PurchMatrixSourceType, VariantRecord, PurchMatrixHeader);

        exit(not PurchMatrixHeader.IsEmpty());
    end;

    /// <summary>
    /// Checks if purchase matrix lines exist for the specified source record.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type (Purchase Header, Purchase Line, etc.)</param>
    /// <param name="VariantRecord">The source record to check (variant type)</param>
    /// <param name="PurchMatrixLine">Purchase matrix line record that will be filtered</param>
    /// <returns>True if lines exist, false otherwise</returns>
    procedure CheckIfPurchMatrixLinesExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line"): Boolean
    var
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixLinesExist(PurchMatrixSourceType, VariantRecord, PurchMatrixLine);

        OnCheckIfPurchMatrixLinesExist_AfterSetFilters(PurchMatrixSourceType, VariantRecord, PurchMatrixLine);

        exit(not PurchMatrixLine.IsEmpty());
    end;

    /// <summary>
    /// Checks if purchase order matrix entries exist for the specified source record.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type (Purchase Header, Purchase Line, etc.)</param>
    /// <param name="VariantRecord">The source record to check (variant type)</param>
    /// <param name="PurchaseOrderMatrixEntry">Purchase order matrix entry record that will be filtered</param>
    /// <returns>True if entries exist, false otherwise</returns>
    procedure CheckIfPurchMatrixEntriesExist(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"): Boolean
    var
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(PurchMatrixSourceType, VariantRecord, PurchaseOrderMatrixEntry);

        OnCheckIfPurchMatrixEntriesExist_AfterSetFilters(PurchMatrixSourceType, VariantRecord, PurchaseOrderMatrixEntry);

        exit(not PurchaseOrderMatrixEntry.IsEmpty());
    end;

    /// <summary>
    /// Suggests a distribution for all locations and item lots using the configured distribution type
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header with distribution settings</param>
    /// <param name="TempPurchMatrixLine">Temporary purchase order matrix lines</param>
    /// <param name="RecordVariant">Variant record containing item lots or variants</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    /// <param name="DistributeByWeightStep">The step of the weight distribution process</param>
    internal procedure Distribute(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixLine: Record "Purch Matrix Line" temporary; RecordVariant: Variant; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary; DistributeByWeightStep: Enum "Distribute By Weight Step")
    var
        IMatrixDistribution: Interface IMatrixDistribution;
    begin
        if PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Bottom Up" then
            exit;

        IMatrixDistribution := PurchMatrixHeader."Distribution Type";
        IMatrixDistribution.Distribute(PurchMatrixHeader, TempPurchMatrixLine, RecordVariant, TempPurchaseOrderMatrixEntry, DistributeByWeightStep);
    end;

    /// <summary>
    /// Releases (unlocks) a purchase order matrix recording lock.
    /// Requires user setup with "Release Matrix Lock Allowed" permission.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type to release the lock for</param>
    /// <param name="VariantRecord">The source record (variant type)</param>
    procedure ReleasePurchaseOrderMatrixLock(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant)
    var
        PurchaseHeader: Record "Purchase Header";
        UserSetup: Record "User Setup";
        PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
        POMErrorHelper: Codeunit "POM Error Helper";
        ConfirmManagement: Codeunit "Confirm Management";
        UnlockMatrixRecordingQst: Label 'The Purchase Order Matrix is locked by user %1.\\Do you really want to unlock the matrix recording?', Comment = '%1 User ID';
    begin
        if not VariantRecord.IsRecord() then
            exit;

        if not UserSetup.Get(UserId()) then
            POMErrorHelper.ThrowUserSetupNotFoundError(CopyStr(UserId(), 1, 50));
        UserSetup.BETFNTestSetupField(UserSetup.FieldNo("BET FN Rel. Mtx. Lock Allowed"));

        FPurchMatrixSourceType.SetFilterCheckIfPurchaseOrderMatrixIsLocked(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        if PurchOrderMatrixRecLock.FindFirst() then
            if not ConfirmManagement.GetResponse(StrSubstNo(UnlockMatrixRecordingQst, PurchOrderMatrixRecLock."User ID"), true) then
                exit;

        PurchaseHeader := VariantRecord;

        this.DeletePurchaseOrderMatrixRecordingLock(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader);
    end;

    /// <summary>
    /// Checks if a purchase order matrix is locked and throws an error if it is.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type to check</param>
    /// <param name="VariantRecord">The source record (variant type)</param>
    procedure CheckIfPurchaseOrderMatrixIsLocked(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant)
    var
        PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
        PurchaseOrderMatrixIsLockedErr: Label 'The Purchase Order Matrix is locked for purchase order %1 by user %2.', Comment = '%1 Purchase Order No., %2 User ID';
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchaseOrderMatrixIsLocked(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        OnCheckIfPurchaseOrderMatrixIsLocked_AfterSetFilters(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        if PurchOrderMatrixRecLock.FindFirst() then
            Error(PurchaseOrderMatrixIsLockedErr, PurchOrderMatrixRecLock."Source No.", PurchOrderMatrixRecLock."User ID");
    end;

    /// <summary>
    /// Creates a recording lock for a purchase order matrix to prevent concurrent editing.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type to create the lock for</param>
    /// <param name="VariantRecord">The source record (variant type)</param>
    procedure CreatePurchaseOrderMatrixRecordingLock(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant)
    var
        PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.InitPurchaseOrderMatrixRecordingLock(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        OnCreatePurchaseOrderMatrixRecordingLock_BeforeInsert(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);
        PurchOrderMatrixRecLock.Insert(false);
    end;

    /// <summary>
    /// Deletes the recording lock for a purchase order matrix.
    /// </summary>
    /// <param name="PurchMatrixSourceType">The source type to delete the lock for</param>
    /// <param name="VariantRecord">The source record (variant type)</param>
    procedure DeletePurchaseOrderMatrixRecordingLock(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant)
    var
        PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterToDeletePurchaseOrderMatrixRecordingLock(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        OnDeletePurchaseOrderMatrixRecordingLock_AfterSetFilters(PurchMatrixSourceType, VariantRecord, PurchOrderMatrixRecLock);

        if not PurchOrderMatrixRecLock.IsEmpty() then
            PurchOrderMatrixRecLock.DeleteAll(true)
    end;

    /// <summary>
    /// Clears any calculated distribution data using the configured distribution type
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header with distribution settings</param>
    /// <param name="SizeRunCode">The size run code, can be empty if no size run should be filtered</param>
    /// <param name="ColourCode">The colour code to clear the data for. The data is cleared for all colours if empty</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemColours(PurchMatrixHeader: Record "Purch Matrix Header"; SizeRunCode: Code[10]; ColourCode: Code[35]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        IMatrixDistribution: Interface IMatrixDistribution;
    begin
        if PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Bottom Up" then
            exit;

        IMatrixDistribution := PurchMatrixHeader."Distribution Type";
        IMatrixDistribution.ClearDistributionDataForItemColours(PurchMatrixHeader, SizeRunCode, ColourCode, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Clears any calculated distribution data for item lots using the configured distribution type.
    /// Only used for top-down distribution, as bottom-up distribution doesn't calculate distribution data.
    /// </summary>
    /// <param name="PurchMatrixHeader">The purchase matrix header configuration</param>
    /// <param name="BETFNLotLine">The item lot line record</param>
    /// <param name="LotCode">The item lot code to clear the data for</param>
    /// <param name="TempPurchaseOrderMatrixEntry">Temporary purchase order matrix entries</param>
    procedure ClearDistributionDataForItemLots(PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNLotLine: Record "BET FN Lot Line"; LotCode: Code[10]; var TempPurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry" temporary)
    var
        IMatrixDistribution: Interface IMatrixDistribution;
    begin
        if PurchMatrixHeader."Distribution Direction" = PurchMatrixHeader."Distribution Direction"::"Bottom Up" then
            exit;

        IMatrixDistribution := PurchMatrixHeader."Distribution Type";
        IMatrixDistribution.ClearDistributionDataForItemLots(PurchMatrixHeader, BETFNLotLine, LotCode, TempPurchaseOrderMatrixEntry);
    end;

    /// <summary>
    /// Creates (saves) purchase matrix headers from a temporary recordset.
    /// Deletes existing headers for the item and creates new ones with sequential entry numbers.
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header configuration for filtering</param>
    /// <param name="PurchMatrixHeaders">Temporary headers to save</param>
    procedure CreatePurchMatrixHeaders(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixHeaders: Record "Purch Matrix Header")
    var
        PurchMatrixHeaderSave: Record "Purch Matrix Header";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        NextEntryNo: Integer;
    begin
        //PurchMatrixHeaders2.Copy(PurchMatrixHeaders, true);

        PurchMatrixHeaderSave.Reset();
        PurchMatrixHeaderSave.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchMatrixHeaderSave.SetRange("Source No.", PurchMatrixHeader."Source No.");
        PurchMatrixHeaderSave.SetRange("Item No.", PurchMatrixHeader."Item No.");
        OnBeforeDeletePurchMatrixHeaders_AfterSetFilters(PurchMatrixHeaderSave);
        if not PurchMatrixHeaderSave.IsEmpty() then
            PurchMatrixHeaderSave.DeleteAll(true);

        PurchMatrixHeaders.Reset();
        if PurchMatrixHeaders.FindSet() then begin
            NextEntryNo := PurchaseOrderMatrixMgt.GetNextPurchMatrixHeaderEntryNo(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.", PurchMatrixHeaderSave);
            repeat
                PurchMatrixHeaderSave.Init();
                PurchMatrixHeaderSave := PurchMatrixHeaders;
                PurchMatrixHeaderSave.Validate("Entry No.", NextEntryNo);
                NextEntryNo += 1;
                PurchMatrixHeaderSave.Insert(false);
            until PurchMatrixHeaders.Next() = 0;
        end;
    end;

    /// <summary>
    /// Creates (saves) purchase matrix lines from a temporary recordset.
    /// Deletes existing lines for the item and creates new ones with sequential line numbers.
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header configuration for filtering</param>
    /// <param name="PurchMatrixLine">Temporary lines to save</param>
    procedure CreatePurchMatrixLines(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLine: Record "Purch Matrix Line")
    var
        PurchMatrixLineSave: Record "Purch Matrix Line";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        NextLineNo: Integer;
    begin
        PurchMatrixLineSave.Reset();
        PurchMatrixLineSave.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchMatrixLineSave.SetRange("Source No.", PurchMatrixHeader."Source No.");
        PurchMatrixLineSave.SetRange("Item No.", PurchMatrixHeader."Item No.");
        OnBeforeDeletePurchMatrixLines_AfterSetFilters(PurchMatrixLineSave);
        if not PurchMatrixLineSave.IsEmpty() then
            PurchMatrixLineSave.DeleteAll(true);

        PurchMatrixLine.Reset();
        if PurchMatrixLine.FindSet() then begin
            NextLineNo := PurchaseOrderMatrixMgt.GetNextPurchMatrixLineLineNo(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.", PurchMatrixLineSave);
            repeat
                PurchMatrixLineSave.Init();
                PurchMatrixLineSave := PurchMatrixLine;
                PurchMatrixLineSave.Validate("Line No.", NextLineNo);
                NextLineNo += 10000;
                PurchMatrixLineSave.Insert(false);
            until PurchMatrixLine.Next() = 0;
        end;
    end;

    /// <summary>
    /// Creates (saves) purchase order matrix entries from a temporary recordset.
    /// Deletes existing entries for the item and creates new ones with sequential entry numbers.
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header configuration for filtering</param>
    /// <param name="PurchaseOrderMatrixEntry">Temporary entries to save</param>
    procedure CreatePurchMatrixEntries(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    var
        PurchaseOrderMatrixEntrySave: Record "Purchase Order Matrix Entry";
        PurchaseOrderMatrixMgt: Codeunit "Purchase Order Matrix Mgt";
        NextEntryNo: Integer;
    begin
        NextEntryNo := 0;

        PurchaseOrderMatrixEntrySave.Reset();
        PurchaseOrderMatrixEntrySave.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchaseOrderMatrixEntrySave.SetRange("Source No.", PurchMatrixHeader."Source No.");
        PurchaseOrderMatrixEntrySave.SetRange("Item No.", PurchMatrixHeader."Item No.");

        this.OnBeforeDeletePurchMatrixEntries_AfterSetFilters(PurchaseOrderMatrixEntrySave);

        if not PurchaseOrderMatrixEntrySave.IsEmpty() then
            PurchaseOrderMatrixEntrySave.DeleteAll(true);

        PurchaseOrderMatrixEntry.Reset();

        if PurchaseOrderMatrixEntry.FindSet() then begin
            NextEntryNo := PurchaseOrderMatrixMgt.GetNextPurchMatrixEntryEntryNo(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.", PurchaseOrderMatrixEntrySave);

            repeat
                PurchaseOrderMatrixEntrySave.Init();
                PurchaseOrderMatrixEntrySave := PurchaseOrderMatrixEntry;
                PurchaseOrderMatrixEntrySave.Validate("Entry No.", NextEntryNo);
                NextEntryNo += 1;
                PurchaseOrderMatrixEntrySave.Insert(false);
            until PurchaseOrderMatrixEntry.Next() = 0;
        end;
    end;

    /// <summary>
    /// Gets the next available entry number for a purchase matrix header.
    /// </summary>
    /// <param name="SourceType">The source document type</param>
    /// <param name="SourceNo">The source document number</param>
    /// <param name="PurchMatrixHeader">Matrix header record for context</param>
    /// <returns>The next available entry number (last entry number + 1)</returns>
    procedure GetNextPurchMatrixHeaderEntryNo(SourceType: Enum "Purchase Document Type"; SourceNo: Code[20]; var PurchMatrixHeader: Record "Purch Matrix Header"): Integer
    begin
        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetCurrentKey("Source No.", "Entry No.", "Source Type");
        PurchMatrixHeader.SetRange("Source Type", SourceType);
        PurchMatrixHeader.SetRange("Source No.", SourceNo);
        PurchMatrixHeader.ReadIsolation(PurchMatrixHeader.ReadIsolation::UpdLock);
        if PurchMatrixHeader.FindLast() then
            exit(PurchMatrixHeader."Entry No." + 1)
        else
            exit(1)
    end;

    /// <summary>
    /// Gets the next available line number for a purchase matrix line.
    /// </summary>
    /// <param name="SourceType">The source document type</param>
    /// <param name="SourceNo">The source document number</param>
    /// <param name="PurchMatrixLine">Matrix line record for context</param>
    /// <returns>The next available line number (last line number + 10000)</returns>
    procedure GetNextPurchMatrixLineLineNo(SourceType: Enum "Purchase Document Type"; SourceNo: Code[20]; var PurchMatrixLine: Record "Purch Matrix Line"): Integer
    begin
        PurchMatrixLine.Reset();
        PurchMatrixLine.SetCurrentKey("Source No.", "Line No.", "Source Type");
        PurchMatrixLine.SetRange("Source Type", SourceType);
        PurchMatrixLine.SetRange("Source No.", SourceNo);
        PurchMatrixLine.ReadIsolation(PurchMatrixLine.ReadIsolation::UpdLock);
        if PurchMatrixLine.FindLast() then
            exit(PurchMatrixLine."Line No." + 10000)
        else
            exit(10000)
    end;

    /// <summary>
    /// Gets the next available entry number for a purchase order matrix entry.
    /// </summary>
    /// <param name="SourceType">The source document type</param>
    /// <param name="SourceNo">The source document number</param>
    /// <param name="PurchaseOrderMatrixEntry">Matrix entry record for context</param>
    /// <returns>The next available entry number (last entry number + 1)</returns>
    procedure GetNextPurchMatrixEntryEntryNo(SourceType: Enum "Purchase Document Type"; SourceNo: Code[20]; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry"): Integer
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetCurrentKey("Source No.", "Entry No.", "Source Type");
        PurchaseOrderMatrixEntry.SetRange("Source Type", SourceType);
        PurchaseOrderMatrixEntry.SetRange("Source No.", SourceNo);
        PurchaseOrderMatrixEntry.ReadIsolation(PurchaseOrderMatrixEntry.ReadIsolation::UpdLock);
        if PurchaseOrderMatrixEntry.FindLast() then
            exit(PurchaseOrderMatrixEntry."Entry No." + 1)
        else
            exit(1)
    end;

    /// <summary>
    /// Retrieves all purchase matrix lines for a header and populates temporary location and date records.
    /// If no lines exist, creates default entries for the header's location and receipt date.
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header to get lines for</param>
    /// <param name="PurchMatrixLineTarget">Target record to populate with matrix lines</param>
    /// <param name="TempLocation">Temporary location record to populate with unique locations</param>
    /// <param name="TempDate">Temporary date record to populate with unique receipt dates</param>
    procedure GetPurchMatrixLines(
                        PurchMatrixHeader: Record "Purch Matrix Header";
                        var PurchMatrixLineTarget: Record "Purch Matrix Line";
                        var TempLocation: Record Location temporary;
                        var TempDate: Record Date temporary)
    var
        PurchMatrixLineSource: Record "Purch Matrix Line";
    begin
        this.ResetPurchMatrixLineTarget(PurchMatrixLineTarget);
        this.SetGetPurchMatrixLinesSourceFilters(PurchMatrixHeader, PurchMatrixLineSource);

        if not PurchMatrixLineSource.FindSet(false) then begin
            this.InsertDefaultDateAndLocationForPurchMatrixHeader(PurchMatrixHeader, TempLocation, TempDate);
            exit;
        end;

        repeat
            this.InsertPurchMatrixLineTarget(PurchMatrixLineSource, PurchMatrixLineTarget);
            this.EnsureTempLocationForPurchMatrixLineTarget(PurchMatrixLineTarget, TempLocation);
            this.EnsureTempDateForPurchMatrixLineTarget(PurchMatrixLineTarget, TempDate);
        until PurchMatrixLineSource.Next() = 0;
    end;

    local procedure ResetPurchMatrixLineTarget(var PurchMatrixLineTarget: Record "Purch Matrix Line")
    begin
        PurchMatrixLineTarget.Reset();

        if not PurchMatrixLineTarget.IsEmpty() then
            PurchMatrixLineTarget.DeleteAll(true);
    end;

    local procedure SetGetPurchMatrixLinesSourceFilters(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchMatrixLineSource: Record "Purch Matrix Line")
    begin
        PurchMatrixLineSource.Reset();
        PurchMatrixLineSource.SetCurrentKey("Source No.", "Item No.", Colour, "Size Run", "Expected Receipt Date");
        PurchMatrixLineSource.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchMatrixLineSource.SetRange("Source No.", PurchMatrixHeader."Source No.");
        PurchMatrixLineSource.SetRange("Item No.", PurchMatrixHeader."Item No.");

        this.OnBeforeGetPurchMatrixLines_AfterSetFilters(PurchMatrixLineSource);
    end;

    local procedure InsertPurchMatrixLineTarget(PurchMatrixLineSource: Record "Purch Matrix Line"; var PurchMatrixLineTarget: Record "Purch Matrix Line")
    begin
        PurchMatrixLineTarget.Init();
        PurchMatrixLineTarget := PurchMatrixLineSource;
        PurchMatrixLineTarget.Insert(false);
    end;

    local procedure EnsureTempLocationForPurchMatrixLineTarget(PurchMatrixLineTarget: Record "Purch Matrix Line"; var TempLocation: Record Location temporary)
    var
        Location: Record Location;
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if PurchMatrixLineTarget."Location Code" = '' then
            exit;

        if TempLocation.Get(PurchMatrixLineTarget."Location Code") then
            exit;

        if not Location.Get(PurchMatrixLineTarget."Location Code") then
            POMErrorHelper.ThrowItemNotFoundError(PurchMatrixLineTarget."Location Code");

        TempLocation.Init();
        TempLocation := Location;
        TempLocation.Insert(false);
    end;

    local procedure EnsureTempDateForPurchMatrixLineTarget(PurchMatrixLineTarget: Record "Purch Matrix Line"; var TempDate: Record Date temporary)
    begin
        if TempDate.Get(TempDate."Period Type"::Date, PurchMatrixLineTarget."Expected Receipt Date") then
            exit;

        TempDate.Init();
        TempDate."Period Start" := PurchMatrixLineTarget."Expected Receipt Date";
        TempDate.Insert(false);
    end;

    local procedure InsertDefaultDateAndLocationForPurchMatrixHeader(PurchMatrixHeader: Record "Purch Matrix Header"; var TempLocation: Record Location temporary; var TempDate: Record Date temporary)
    var
        Location: Record Location;
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        // there are no entries, so at least add the expected receipt date and the location of the purchase order
        Clear(TempDate);
        TempDate."Period Start" := PurchMatrixHeader."Expected Receipt Date";
        TempDate.Insert(false);

        Clear(TempLocation);
        Location.SetLoadFields(Location.Code);
        if not Location.Get(PurchMatrixHeader."Location Code") then
            POMErrorHelper.ThrowLocationNotFoundError(PurchMatrixHeader."Location Code");

        TempLocation := Location;
        TempLocation.Insert(false);
    end;

    /// <summary>
    /// Retrieves all purchase order matrix entries for a header into a target record.
    /// Deletes existing entries in target and copies all matching entries from source.
    /// </summary>
    /// <param name="PurchMatrixHeader">The matrix header to get entries for</param>
    /// <param name="PurchaseOrderMatrixEntryTarget">Target record to populate with matrix entries</param>
    procedure GetPurchMatrixEntries(PurchMatrixHeader: Record "Purch Matrix Header";
                                            var PurchaseOrderMatrixEntryTarget: Record "Purchase Order Matrix Entry")
    var
        PurchaseOrderMatrixEntrySource: Record "Purchase Order Matrix Entry";
        IsHandled: Boolean;
    begin
        PurchaseOrderMatrixEntryTarget.Reset();
        if not PurchaseOrderMatrixEntryTarget.IsEmpty() then
            PurchaseOrderMatrixEntryTarget.DeleteAll(true);

        IsHandled := false;

        this.OnBeforeGetPurchaseOrderMatrixEntries(PurchMatrixHeader, PurchaseOrderMatrixEntrySource, PurchaseOrderMatrixEntryTarget, IsHandled);
        if IsHandled then
            exit;

        PurchaseOrderMatrixEntrySource.Reset();
        PurchaseOrderMatrixEntrySource.SetCurrentKey("Source No.", "Item No.", Colour, "Size Run", "Expected Receipt Date");
        PurchaseOrderMatrixEntrySource.SetRange("Source Type", PurchMatrixHeader."Source Type");
        PurchaseOrderMatrixEntrySource.SetRange("Source No.", PurchMatrixHeader."Source No.");
        PurchaseOrderMatrixEntrySource.SetRange("Item No.", PurchMatrixHeader."Item No.");
        this.OnBeforeGetPurchMatrixEntries_AfterSetFilters(PurchaseOrderMatrixEntrySource);
        if PurchaseOrderMatrixEntrySource.FindSet(false) then
            repeat
                PurchaseOrderMatrixEntryTarget.Init();
                PurchaseOrderMatrixEntryTarget := PurchaseOrderMatrixEntrySource;
                PurchaseOrderMatrixEntryTarget.Insert(false);
            until PurchaseOrderMatrixEntrySource.Next() = 0
    end;

    /// <summary>
    /// Initializes the purchase matrix for a purchase line item.
    /// Creates matrix headers for all assigned colours and sets up recording locks.
    /// Validates user permissions and purchase order status before initialization.
    /// </summary>
    /// <param name="PurchaseLine">The purchase line to initialize the matrix for</param>
    /// <param name="PurchMatrixHeaderSlide">Matrix header for sliding mode (if enabled)</param>
    /// <param name="PurchMatrixHeader">Matrix header record to populate</param>
    procedure InitializePurchMatrix(PurchaseLine: Record "Purchase Line"; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; var PurchMatrixHeader: Record "Purch Matrix Header")
    var
        PurchaseHeader: Record "Purchase Header";
        UserSetup: Record "User Setup";
        PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup";
        PurchMatrixHeaderExist: Record "Purch Matrix Header";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        PurchMatrixInitializationHelper: Codeunit "Purch Matrix Init Helper";
        IsHandled: Boolean;
        NextEntryNo: Integer;
        FirstColour: Code[35];
    begin
        this.PrepareInitializePurchMatrixContext(PurchaseLine, PurchaseHeader, PurchaseOrderMatrixSetup, UserSetup);

        this.OnBeforeInitializePurchaseMatrix(PurchaseLine, PurchMatrixHeaderSlide, PurchMatrixHeader, UserSetup, IsHandled);
        if IsHandled then
            exit;

        PurchMatrixInitializationHelper.ReloadPurchaseHeaderForInitialize(PurchaseLine, PurchaseHeader);
        NextEntryNo := this.GetNextPurchMatrixHeaderEntryNo(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchMatrixHeaderExist);
        PurchMatrixInitializationHelper.PrepareAssignedColoursForInitialize(PurchaseLine, BETFNColoursAssigned, FirstColour);
        this.InitializeFirstSlideHeaderIfNotSliding(PurchaseLine, PurchaseHeader, PurchaseOrderMatrixSetup, PurchMatrixHeaderExist, FirstColour, PurchMatrixHeaderSlide, UserSetup, NextEntryNo);
        this.CreateHeadersForAssignedColours(PurchaseLine, PurchaseHeader, PurchaseOrderMatrixSetup, PurchMatrixHeaderExist, BETFNColoursAssigned, PurchMatrixHeaderSlide, PurchMatrixHeader, UserSetup, NextEntryNo);
        this.SelectDefaultSlideHeader(PurchaseLine, PurchMatrixHeaderSlide, FirstColour);

        PurchMatrixHeaderSlide.Reset();
        PurchMatrixHeader.Reset();
    end;

    local procedure PrepareInitializePurchMatrixContext(PurchaseLine: Record "Purchase Line"; var PurchaseHeader: Record "Purchase Header"; var PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup"; var UserSetup: Record "User Setup")
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        BETFNLicenseCheckMgt.CheckLicense();
        PurchaseLine.TestField("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.TestField("Document No.");
        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.");

        if not PurchaseHeader.Get(PurchaseLine."Document Type", PurchaseLine."Document No.") then
            POMErrorHelper.ThrowPurchaseHeaderNotFoundError(PurchaseLine."Document Type", PurchaseLine."Document No.");
        PurchaseHeader.TestField("BET FN Distribution Direction");
        PurchaseHeader.TestField("BET FN Matrix Recording Type");
        PurchaseHeader.TestField("BET FN Matrix Input Completed", false);
        PurchaseHeader.TestStatusOpen();

        PurchaseOrderMatrixSetup.SetLoadFields("Matrix Recording by Sliding");
        if not PurchaseOrderMatrixSetup.Get() then
            POMErrorHelper.ThrowSetupNotFoundError();

        if not UserSetup.Get(UserId()) then
            POMErrorHelper.ThrowUserSetupNotFoundError(CopyStr(UserId(), 1, 50));
        UserSetup.BETFNTestSetupField(UserSetup.FieldNo("BET FN Allow Mtx. Recording"));

        this.CheckIfPurchaseOrderMatrixIsLocked(Enum::"Purch Matrix Source Type"::"Purchase Line", PurchaseLine);
        this.CreatePurchaseOrderMatrixRecordingLock(Enum::"Purch Matrix Source Type"::"Purchase Line", PurchaseLine);
    end;

    local procedure InitializeFirstSlideHeaderIfNotSliding(PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup"; var PurchMatrixHeaderExist: Record "Purch Matrix Header"; FirstColour: Code[35]; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; UserSetup: Record "User Setup"; var NextEntryNo: Integer)
    begin
        if PurchaseOrderMatrixSetup."Matrix Recording by Sliding" then
            exit;

        this.InitializePurchMatrixHeaderSlideForColour(PurchaseLine, PurchaseHeader, PurchaseOrderMatrixSetup, PurchMatrixHeaderExist, FirstColour, PurchMatrixHeaderSlide, NextEntryNo);
        this.InsertOrModifyPurchMatrixHeader(PurchaseLine, PurchMatrixHeaderSlide, UserSetup);
    end;

    local procedure CreateHeadersForAssignedColours(PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup"; var PurchMatrixHeaderExist: Record "Purch Matrix Header"; var BETFNColoursAssigned: Record "BET FN Colours Assigned"; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; var PurchMatrixHeader: Record "Purch Matrix Header"; UserSetup: Record "User Setup"; var NextEntryNo: Integer)
    begin
        repeat
            if PurchaseOrderMatrixSetup."Matrix Recording by Sliding" then begin
                this.InitializePurchMatrixHeaderSlideForColour(PurchaseLine, PurchaseHeader, PurchaseOrderMatrixSetup, PurchMatrixHeaderExist, BETFNColoursAssigned."Colour Code", PurchMatrixHeaderSlide, NextEntryNo);
                this.InsertOrModifyPurchMatrixHeader(PurchaseLine, PurchMatrixHeaderSlide, UserSetup);
            end;

            PurchMatrixHeader.Init();
            PurchMatrixHeader := PurchMatrixHeaderSlide;

            if not PurchaseOrderMatrixSetup."Matrix Recording by Sliding" then begin
                PurchMatrixHeader.Validate(Colour, BETFNColoursAssigned."Colour Code");
                PurchMatrixHeader.Validate("Entry No.", NextEntryNo);
                NextEntryNo += 1;
            end;

            this.InsertOrModifyPurchMatrixHeader(PurchaseLine, PurchMatrixHeader, UserSetup);
        until BETFNColoursAssigned.Next() = 0;
    end;

    local procedure SelectDefaultSlideHeader(PurchaseLine: Record "Purchase Line"; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; FirstColour: Code[35])
    begin
        if PurchaseLine."BET FN Colour" = '' then
            PurchMatrixHeaderSlide.SetRange(Colour, FirstColour)
        else
            PurchMatrixHeaderSlide.SetRange(Colour, PurchaseLine."BET FN Colour");

        if PurchMatrixHeaderSlide.FindFirst() then; // set the first colour as default if not set, otherwise set the assigned colour as default
    end;

    local procedure InitializePurchMatrixHeaderSlideForColour(PurchaseLine: Record "Purchase Line"; PurchaseHeader: Record "Purchase Header"; PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup"; var PurchMatrixHeaderExist: Record "Purch Matrix Header"; ColourCode: Code[35]; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; var NextEntryNo: Integer)
    var
        PurchMatrixInitializationHelper: Codeunit "Purch Matrix Init Helper";
    begin
        PurchMatrixInitializationHelper.SetPurchMatrixHeaderFilterForColour(PurchaseLine, ColourCode, PurchMatrixHeaderExist);

        if not PurchMatrixHeaderExist.FindFirst() then begin
            PurchMatrixHeaderSlide.Init();
            PurchMatrixHeaderSlide.Validate("Source Type", PurchaseLine."Document Type");
            PurchMatrixHeaderSlide.Validate("Source No.", PurchaseLine."Document No.");
            PurchMatrixHeaderSlide.Validate("Entry No.", NextEntryNo);
            NextEntryNo += 1;
            PurchMatrixHeaderSlide.Validate("Matrix Recording by Sliding", PurchaseOrderMatrixSetup."Matrix Recording by Sliding");
            PurchMatrixHeaderSlide.Validate("Buy-from Vendor No.", PurchaseHeader."Buy-from Vendor No.");
            PurchMatrixHeaderSlide.Validate("Location Code", PurchaseHeader."Location Code");
            PurchMatrixHeaderSlide.Validate("Season Code", PurchaseHeader."BET FN Order Season");
            PurchMatrixHeaderSlide.Validate("Item No.", PurchaseLine."No.");
            PurchMatrixHeaderSlide.Validate("Division Code", PurchaseLine."BET FN Division");
            PurchMatrixHeaderSlide.Validate("Main Waregroup Code", PurchaseLine."BET FN Main Waregroup");
            PurchMatrixHeaderSlide.Validate("Item Category Code", PurchaseLine."Item Category Code");
            PurchMatrixHeaderSlide.Validate("Brand Code", PurchaseLine."BET FN Brand");
            PurchMatrixHeaderSlide.Validate("Colour", ColourCode);
            PurchMatrixHeaderSlide.Validate("Expected Receipt Date", PurchaseLine."Expected Receipt Date");
            PurchMatrixHeaderSlide.Validate("Distribution Direction", PurchaseHeader."BET FN Distribution Direction");
            PurchMatrixHeaderSlide.Validate("Matrix Recording Type", PurchaseHeader."BET FN Matrix Recording Type");
            PurchMatrixHeaderSlide.Validate("Distribution Type", PurchMatrixHeaderSlide."Distribution Type"::"Weight (Location)");
            exit;
        end;

        PurchMatrixHeaderSlide.Init();
        PurchMatrixHeaderSlide := PurchMatrixHeaderExist;
    end;

    local procedure InsertOrModifyPurchMatrixHeader(PurchaseLine: Record "Purchase Line"; var PurchMatrixHeaderToSave: Record "Purch Matrix Header"; UserSetup: Record "User Setup")
    begin
        this.OnBeforeInsertPurchaseMatrixHeader(PurchaseLine, PurchMatrixHeaderToSave, UserSetup);

        if not PurchMatrixHeaderToSave.Insert(false) then
            PurchMatrixHeaderToSave.Modify(false);
    end;

    /// <summary>
    /// Retrieves the appropriate temporary matrix header data based on recording mode.
    /// For sliding mode, gets the exact entry; for non-sliding, finds the matching colour.
    /// </summary>
    /// <param name="PurchMatrixHeader">The source matrix header</param>
    /// <param name="TempPurchMatrixHeader">Temporary matrix header to populate</param>
    internal procedure GetTempPurchMatrixHeaderData(PurchMatrixHeader: Record "Purch Matrix Header"; var TempPurchMatrixHeader: Record "Purch Matrix Header")
    var
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        if PurchMatrixHeader."Matrix Recording by Sliding" then begin
            if not TempPurchMatrixHeader.Get(PurchMatrixHeader."Source Type", PurchMatrixHeader."Source No.", PurchMatrixHeader."Entry No.") then
                POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();
        end
        else begin
            TempPurchMatrixHeader.Reset();
            TempPurchMatrixHeader.SetRange(Colour, PurchMatrixHeader.Colour);
            if not TempPurchMatrixHeader.FindFirst() then
                POMErrorHelper.ThrowPurchMatrixHeaderNotLoadedError();
        end;

    end;

    /// <summary>
    /// Deletes all matrix headers associated with a purchase header.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header for which to delete matrix headers</param>
    internal procedure DeletePurchMatrixHeadersForPurchaseHeader(PurchaseHeader: Record "Purchase Header")
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixHeadersExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixHeader);

        OnDeletePurchMatrixHeadersForPurchaseHeader_AfterSetFilters(PurchaseHeader, PurchMatrixHeader);

        if not PurchMatrixHeader.IsEmpty() then
            PurchMatrixHeader.DeleteAll(true);
    end;

    /// <summary>
    /// Deletes all matrix lines associated with a purchase header.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header for which to delete matrix lines</param>
    internal procedure DeletePurchMatrixLinesForPurchaseHeader(PurchaseHeader: Record "Purchase Header")
    var
        PurchMatrixLine: Record "Purch Matrix Line";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixLinesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixLine);

        OnDeletePurchMatrixLinesForPurchaseHeader_AfterSetFilters(PurchaseHeader, PurchMatrixLine);

        if not PurchMatrixLine.IsEmpty() then
            PurchMatrixLine.DeleteAll(true);
    end;

    /// <summary>
    /// Deletes all matrix entries associated with a purchase header.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header for which to delete matrix entries</param>
    internal procedure DeletePurchMatrixEntriesForPurchaseHeader(PurchaseHeader: Record "Purchase Header")
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchaseOrderMatrixEntry);

        OnDeletePurchMatrixEntriesForPurchaseHeader_AfterSetFilters(PurchaseHeader, PurchaseOrderMatrixEntry);

        if not PurchaseOrderMatrixEntry.IsEmpty() then
            PurchaseOrderMatrixEntry.DeleteAll(true);
    end;

    /// <summary>
    /// Deletes all matrix entries associated with a purchase line.
    /// Skips deletion if line type is not Item or No. is empty.
    /// </summary>
    /// <param name="PurchaseLine">The purchase line for which to delete matrix entries</param>
    internal procedure DeletePurchMatrixEntriesForPurchaseLine(PurchaseLine: Record "Purchase Line")
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
    begin

        if PurchaseLine.Type <> PurchaseLine.Type::Item then
            exit;

        if PurchaseLine."No." = '' then
            exit;

        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Line", PurchaseLine, PurchaseOrderMatrixEntry);

        PurchaseOrderMatrixEntry.SetRange("Item No.", PurchaseLine."No.");
        if PurchaseLine."BET FN Lot Code" = '' then begin
            PurchaseOrderMatrixEntry.SetFilter("Matrix Recording Type", '%1|%2', PurchaseOrderMatrixEntry."Matrix Recording Type"::"Size Run Horizontal", PurchaseOrderMatrixEntry."Matrix Recording Type"::"Size Run Vertical");
            PurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", PurchaseLine."Variant Code");
        end else begin
            PurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchaseOrderMatrixEntry."Matrix Recording Type"::"Item Lot");
            PurchaseOrderMatrixEntry.SetRange("Matrix Recording Value", PurchaseLine."BET FN Lot Code");
        end;

        this.OnDeletePurchMatrixEntriesForPurchaseLine_AfterSetFilters(PurchaseLine, PurchaseOrderMatrixEntry);

        if not PurchaseOrderMatrixEntry.IsEmpty() then
            PurchaseOrderMatrixEntry.DeleteAll(true);
    end;

    /// <summary>
    /// Opens the User Setup page for the current user.
    /// </summary>
    /// <param name="ReceivedErr">Error information passed to the handler</param>
    internal procedure OpenUserSetupPage(ReceivedErr: ErrorInfo)
    var
        UserSetup: Record "User Setup";
        PageManagement: Codeunit "Page Management";
    begin
        UserSetup.Reset();
        UserSetup.SetRange("User ID", UserId());

        PageManagement.PageRun(UserSetup);
    end;

    /// <summary>
    /// Gets the item distribution creation type that corresponds to a matrix recording type.
    /// </summary>
    /// <param name="MatrixRecordingType">The matrix recording type to convert</param>
    /// <returns>The corresponding item distribution creation type</returns>
    internal procedure GetItemDistributionCreationType(MatrixRecordingType: Enum "Matrix Recording Type"): Enum "Item Distr. Creation Type"
    var
        ItemDistrCreationType: Record "Item Distr. Creation Type";
        POMErrorHelper: Codeunit "POM Error Helper";
    begin
        ItemDistrCreationType.SetLoadFields("Item Distr. Creation Type");
        if not ItemDistrCreationType.Get(MatrixRecordingType) then
            POMErrorHelper.ThrowSetupNotFoundError();

        exit(ItemDistrCreationType."Item Distr. Creation Type");
    end;

    /// <summary>
    /// Completes the matrix input process and creates distributions from purchase order.
    /// Validates matrix data exists and processes purchase lines into distributions.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header to complete matrix input for</param>
    /// <param name="AskConfirm">If true, asks for user confirmation before creating distributions</param>
    internal procedure CompleteMatrixInput(var PurchaseHeader: Record "Purchase Header"; AskConfirm: Boolean)
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
        PurchMatrixLine: Record "Purch Matrix Line";
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary;
        PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        FPurchMatrixSourceType: Codeunit FPurchMatrixSourceType;
        POMErrorHelper: Codeunit "POM Error Helper";
        IFillItemDistributionFromMatrix: Interface IFillDistributionFromMatrix;
        NoMatrixInputStartedErr: Label 'Matrix input has not been started for this purchase order.';
        ReallyCompleteMatrixInputQst: Label 'Are you sure you want to mark the matrix input as completed for this purchase order? This action cannot be undone.';
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField("BET FN Matrix Input Completed", false);
        PurchaseHeader.TestField("Location Code");
        PurchaseHeader.TestStatusOpen();

        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchaseOrderMatrixEntry);

        if PurchaseOrderMatrixEntry.IsEmpty() then
            Error(NoMatrixInputStartedErr);

        if AskConfirm then
            if not ConfirmManagement.GetResponse(ReallyCompleteMatrixInputQst, false) then
                exit;

        PurchaseOrderMatrixSetup.SetLoadFields("Store Distributions");
        if not PurchaseOrderMatrixSetup.Get() then
            POMErrorHelper.ThrowSetupNotFoundError();

        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixEntriesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchaseOrderMatrixEntry);
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchaseOrderMatrixEntry."Line Type"::Location);
        PurchaseOrderMatrixEntry.SetFilter("Location Code", '<>%1', PurchaseHeader."Location Code");
        PurchaseOrderMatrixEntry.SetFilter(Quantity, '<>%1', 0);

        // There is no need for creating distributions if there are no entries different from the purchase order location
        if not PurchaseOrderMatrixEntry.IsEmpty() then begin
            PurchaseHeader.Validate("BET FN SkipMatrixCheckonRel", true);
            ReleasePurchaseDocument.Run(PurchaseHeader);

            // 1. create distribution for purchase order
            IFillItemDistributionFromMatrix := GetItemDistributionCreationType(PurchaseHeader."BET FN Matrix Recording Type");
            IFillItemDistributionFromMatrix.CreateDistributionsFromPurchaseOrder(PurchaseHeader, TempBETFNDistributionHdrPurch);

            // 2. fill in values from matrix input
            IFillItemDistributionFromMatrix.CopyMatrixEntriesToItemDistribution(PurchaseHeader, TempBETFNDistributionHdrPurch);

            // 3. if configured, store the distributions
            if PurchaseOrderMatrixSetup."Store Distributions" then
                IFillItemDistributionFromMatrix.StoreItemDistributions(TempBETFNDistributionHdrPurch);
        end;

        // 3. delete matrix entries
        PurchaseOrderMatrixEntry.SetRange("Line Type");
        PurchaseOrderMatrixEntry.SetRange("Location Code");
        PurchaseOrderMatrixEntry.SetRange(Quantity);
        PurchaseOrderMatrixEntry.DeleteAll(true);

        // 4. delete matrix lines
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixLinesExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixLine);
        if not PurchMatrixLine.IsEmpty() then
            PurchMatrixLine.DeleteAll(true);

        // 5. delete matrix headers
        FPurchMatrixSourceType.SetFilterCheckIfPurchMatrixHeadersExist(Enum::"Purch Matrix Source Type"::"Purchase Header", PurchaseHeader, PurchMatrixHeader);
        if not PurchMatrixHeader.IsEmpty() then
            PurchMatrixHeader.DeleteAll(true);

        // 6. mark purchase order as completed for matrix input
        PurchaseHeader.Validate("BET FN Matrix Input Completed", true);
        PurchaseHeader.Modify(false);
    end;

    /// <summary>
    /// Displays an error message that renaming records is not allowed for the specified table.
    /// </summary>
    /// <param name="TableCaption">The caption of the table where renaming was attempted</param>
    internal procedure ShowRenameError(TableCaption: Text)
    var
        RenameNotAllowedErr: Label 'Renaming records in the %1 table is not allowed.', Comment = '%1 table caption';
    begin
        Error(RenameNotAllowedErr, TableCaption);
    end;

    /// <summary>
    /// Finds the field index for a specific size code in the distribution line.
    /// Searches through Field 1 to Field 40 to find the matching size.
    /// </summary>
    /// <param name="BETFNDistributionLinePurchSource">The source distribution line to search in</param>
    /// <param name="SizeCode">The size code to find</param>
    /// <param name="TempBETFNDistributionLinePurchSource">Temporary buffer for the size line</param>
    /// <returns>The field index (0-based from Field 1), or -1 if not found</returns>
    internal procedure FindItemDistributionSizeIndex(BETFNDistributionLinePurchSource: Record "BET FN Distribution Line Purch"; SizeCode: Code[10]; var TempBETFNDistributionLinePurchSource: Record "BET FN Distribution Line Purch" temporary): Integer
    var
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
        POMErrorHelper: Codeunit "POM Error Helper";
        RecordRefSize: RecordRef;
        FieldRefSize: FieldRef;
        FieldNo: Integer;
    begin
        TempBETFNDistributionLinePurchSource.Reset();
        TempBETFNDistributionLinePurchSource.SetRange("Allocation Type", BETFNDistributionLinePurchSource."Allocation Type");
        TempBETFNDistributionLinePurchSource.SetRange("Distribution No.", BETFNDistributionLinePurchSource."Distribution No.");
        TempBETFNDistributionLinePurchSource.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Size);
        TempBETFNDistributionLinePurchSource.SetRange("Attached to", BETFNDistributionLinePurchSource."Attached to");

        if not TempBETFNDistributionLinePurchSource.FindFirst() then begin
            BETFNDistributionLinePurch.Reset();
            BETFNDistributionLinePurch.SetRange("Allocation Type", BETFNDistributionLinePurchSource."Allocation Type");
            BETFNDistributionLinePurch.SetRange("Distribution No.", BETFNDistributionLinePurchSource."Distribution No.");
            BETFNDistributionLinePurch.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Size);
            BETFNDistributionLinePurch.SetRange("Attached to", BETFNDistributionLinePurchSource."Attached to");
            if not BETFNDistributionLinePurch.FindFirst() then
                POMErrorHelper.ThrowDistributionLineNotFoundError(BETFNDistributionLinePurchSource."Item No.", BETFNDistributionLinePurchSource.Colour, BETFNDistributionLinePurchSource."Size Run", BETFNDistributionLinePurchSource."Location Code");

            TempBETFNDistributionLinePurchSource := BETFNDistributionLinePurch;
            TempBETFNDistributionLinePurchSource.Insert(false);
        end;

        RecordRefSize.GetTable(TempBETFNDistributionLinePurchSource);

        for FieldNo := BETFNDistributionLinePurch.FieldNo("Field 1") to BETFNDistributionLinePurch.FieldNo("Field 40") do begin
            FieldRefSize := RecordRefSize.Field(FieldNo);

            if Format(FieldRefSize.Value()) = SizeCode then
                exit(FieldNo - BETFNDistributionLinePurch.FieldNo("Field 1"));
        end;

        exit(-1);   // return a value that is not valid
    end;

    /// <summary>
    /// Creates distribution headers from a released purchase order.
    /// Groups purchase lines by Item, Location, Colour, and Size Run to create distribution headers.
    /// Only creates headers where matrix entries exist for distribution.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header (must be Released Order)</param>
    /// <param name="TempBETFNDistributionHdrPurch">Returns temporary distribution headers created</param>
    internal procedure CreateDistributionHeaderFromPurchaseOrder(PurchaseHeader: Record "Purchase Header"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        PurchaseLine: Record "Purchase Line";
        xPurchaseLine: Record "Purchase Line";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        CreateNewHeader: Boolean;
    begin
        PurchaseHeader.TestField("Document Type", PurchaseHeader."Document Type"::Order);
        PurchaseHeader.TestField("No.");
        PurchaseHeader.TestField(Status, PurchaseHeader.Status::Released);

        BETFNHelpersSetup.GetFashionSetup(BETFNFashionSetup);

        if BETFNFashionSetup.Distributions = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", BETFNFashionSetup.FieldNo(Distributions));

        TempBETFNDistributionHdrPurch.Reset();
        TempBETFNDistributionHdrPurch.DeleteAll(false);

        this.SetPurchaseLineFilterForCreateDistributionHeader(PurchaseHeader, PurchaseLine);

        if not PurchaseLine.FindSet() then
            exit;

        Clear(xPurchaseLine);

        repeat
            CreateNewHeader := (xPurchaseLine."No." <> PurchaseLine."No.") or (xPurchaseLine."Location Code" <> PurchaseLine."Location Code") or (xPurchaseLine."BET FN Colour" <> PurchaseLine."BET FN Colour") or (xPurchaseLine."BET FN Size Run" <> PurchaseLine."BET FN Size Run");

            this.OnBeforeCheckCreateNewHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, xPurchaseLine, CreateNewHeader);

            if CreateNewHeader then
                this.TryCreateDistributionHeaderForPurchaseLine(PurchaseHeader, PurchaseLine, BETFNFashionSetup, TempBETFNDistributionHdrPurch);

            xPurchaseLine := PurchaseLine;
        until PurchaseLine.Next() = 0;
    end;

    local procedure SetPurchaseLineFilterForCreateDistributionHeader(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document Type", "Document No.", Type, "No.", "Location Code", "BET FN Colour");
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetFilter("No.", '<>%1', '');
        PurchaseLine.SetFilter("BET FN Size Run", '<>%1', '');
        PurchaseLine.SetFilter("BET FN Colour", '<>%1', '');
        PurchaseLine.SetFilter("Location Code", '<>%1', '');

        this.OnAfterSetPurchaseLineFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine);
    end;

    local procedure TryCreateDistributionHeaderForPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; BETFNFashionSetup: Record "BET FN Fashion Setup"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
        if not this.IsDistributionHeaderMissingForPurchaseLine(PurchaseHeader, PurchaseLine, TempBETFNDistributionHdrPurch) then
            exit;

        if not this.HasMatrixEntriesForDistributionHeader(PurchaseHeader, PurchaseLine) then
            exit;

        this.InsertDistributionHeaderFromPurchaseLine(PurchaseHeader, PurchaseLine, BETFNFashionSetup, TempBETFNDistributionHdrPurch);
    end;

    local procedure IsDistributionHeaderMissingForPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary): Boolean
    begin
        TempBETFNDistributionHdrPurch.Reset();
        TempBETFNDistributionHdrPurch.SetRange("Allocation Type", TempBETFNDistributionHdrPurch."Allocation Type"::Purchase);
        TempBETFNDistributionHdrPurch.SetRange("Source Document No.", PurchaseHeader."No.");
        TempBETFNDistributionHdrPurch.SetRange("Item No.", PurchaseLine."No.");
        TempBETFNDistributionHdrPurch.SetRange("Size Run", PurchaseLine."BET FN Size Run");
        TempBETFNDistributionHdrPurch.SetRange(Colour, PurchaseLine."BET FN Colour");
        TempBETFNDistributionHdrPurch.SetRange("Distribute from Location Code", PurchaseLine."Location Code");

        this.OnAfterSetTempDistributionHeaderFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, TempBETFNDistributionHdrPurch);

        exit(TempBETFNDistributionHdrPurch.IsEmpty());
    end;

    local procedure HasMatrixEntriesForDistributionHeader(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"): Boolean
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
        MatrixRecordingTypeInvalidErr: Label 'The %1 %2 is not valid for creating distributions from purchase order.', Comment = '%1=field caption, %2=field value';
    begin
        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");
        PurchaseOrderMatrixEntry.SetRange("Item No.", PurchaseLine."No.");
        PurchaseOrderMatrixEntry.SetRange(Colour, PurchaseLine."BET FN Colour");
        PurchaseOrderMatrixEntry.SetRange("Line Type", PurchaseOrderMatrixEntry."Line Type"::Location);
        PurchaseOrderMatrixEntry.SetRange("Matrix Recording Type", PurchaseHeader."BET FN Matrix Recording Type");
        PurchaseOrderMatrixEntry.SetFilter("Location Code", '<>%1', PurchaseLine."Location Code");
        PurchaseOrderMatrixEntry.SetFilter(Quantity, '<>%1', 0);

        this.OnAfterSetPurchaseMatrixEntryFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, PurchaseOrderMatrixEntry);

        case PurchaseHeader."BET FN Matrix Recording Type" of
            PurchaseHeader."BET FN Matrix Recording Type"::"Size Run Vertical":
                PurchaseOrderMatrixEntry.SetRange("Size Run", PurchaseLine."BET FN Size Run");

            PurchaseHeader."BET FN Matrix Recording Type"::"Size Run Horizontal":
                PurchaseOrderMatrixEntry.SetFilter("Matrix Recording Value", this.GetVariantFilterForColourAndSizeRun(PurchaseLine."No.", PurchaseLine."BET FN Colour", PurchaseLine."BET FN Size Run"));

            else
                Error(MatrixRecordingTypeInvalidErr, PurchaseHeader.FieldCaption("BET FN Matrix Recording Type"), PurchaseHeader."BET FN Matrix Recording Type");
        end;

        exit(not PurchaseOrderMatrixEntry.IsEmpty());
    end;

    local procedure InsertDistributionHeaderFromPurchaseLine(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; BETFNFashionSetup: Record "BET FN Fashion Setup"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    var
        BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch";
        NoSeries: Codeunit "No. Series";
        ValidateDistributionPercent: Boolean;
    begin
        BETFNDistributionHdrPurch.Init();
        BETFNDistributionHdrPurch.Validate("Allocation Type", BETFNDistributionHdrPurch."Allocation Type"::Purchase);
        #pragma warning disable PC0037
        BETFNDistributionHdrPurch."No." := NoSeries.GetNextNo(BETFNFashionSetup.Distributions, WorkDate(), true);
        BETFNDistributionHdrPurch."No. Series" := BETFNFashionSetup.Distributions;
        #pragma warning restore PC0037
        BETFNDistributionHdrPurch.Validate("Source Document No.", PurchaseHeader."No.");
        BETFNDistributionHdrPurch.Validate("Item No.", PurchaseLine."No.");
        BETFNDistributionHdrPurch.Validate("Size Run", PurchaseLine."BET FN Size Run");
        BETFNDistributionHdrPurch.Validate(Colour, PurchaseLine."BET FN Colour");
        BETFNDistributionHdrPurch.Validate("Distribute from Location Code", PurchaseLine."Location Code");
        BETFNDistributionHdrPurch.Validate(Description, PurchaseHeader."Posting Description");
        BETFNDistributionHdrPurch.Validate("Purchaser Code", PurchaseHeader."Purchaser Code");

        ValidateDistributionPercent := this.ApplyDistributionPercentFromPurchMatrixHeader(PurchaseHeader, PurchaseLine, BETFNDistributionHdrPurch);
        if ValidateDistributionPercent then begin
            BETFNDistributionHdrPurch.Validate("Distribute %", 0);
            BETFNDistributionHdrPurch.Validate("Distribute %", 100);
        end;

        this.OnBeforeInsertDistributionHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, BETFNDistributionHdrPurch);
        BETFNDistributionHdrPurch.Insert(true);
        this.OnAfterInsertDistributionHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, BETFNDistributionHdrPurch);

        TempBETFNDistributionHdrPurch := BETFNDistributionHdrPurch;
        TempBETFNDistributionHdrPurch.Insert(false);
    end;

    local procedure ApplyDistributionPercentFromPurchMatrixHeader(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"): Boolean
    var
        PurchMatrixHeader: Record "Purch Matrix Header";
    begin
        if PurchaseHeader."BET FN Distribution Direction" <> PurchaseHeader."BET FN Distribution Direction"::"Top Down" then
            exit(true);

        PurchMatrixHeader.Reset();
        PurchMatrixHeader.SetCurrentKey("Source No.", "Entry No.", "Source Type");
        PurchMatrixHeader.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchMatrixHeader.SetRange("Source No.", PurchaseHeader."No.");
        PurchMatrixHeader.SetRange("Item No.", BETFNDistributionHdrPurch."Item No.");
        PurchMatrixHeader.SetRange(Colour, BETFNDistributionHdrPurch.Colour);

        if not PurchMatrixHeader.FindFirst() then
            exit(true);

        if not (PurchMatrixHeader."Distribution %" in [0, 100]) then begin
            BETFNDistributionHdrPurch.Validate("Distribute %", PurchMatrixHeader."Distribution %");
            this.OnAfterSetPurchaseMatrixData_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, PurchMatrixHeader, BETFNDistributionHdrPurch);
            exit(false);
        end;

        this.OnAfterSetPurchaseMatrixData_CreateDistribHeaderFromPurchOrder(PurchaseHeader, PurchaseLine, PurchMatrixHeader, BETFNDistributionHdrPurch);
        exit(true);
    end;

    local procedure GetVariantFilterForColourAndSizeRun(ItemNo: Code[20]; ColourCode: Code[35]; SizeRun: Code[10]): Text
    var
        ItemVariant: Record "Item Variant";
        VariantFilter: Text;
    begin
        Clear(VariantFilter);

        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo);
        ItemVariant.SetRange("BET FN Colour", ColourCode);
        ItemVariant.SetRange("BET FN Size Run", SizeRun);
        ItemVariant.SetLoadFields(Code);

        if not ItemVariant.FindSet(false) then
            exit('');

        repeat
            if VariantFilter <> '' then
                VariantFilter := VariantFilter + '|';

            VariantFilter := VariantFilter + ItemVariant.Code;
        until ItemVariant.Next() = 0;

        exit(VariantFilter);
    end;

    /// <summary>
    /// Stores a purchase distribution by creating direct shipment purchase orders for each location.
    /// Splits quantities from the source order to create individual location-specific orders.
    /// </summary>
    /// <param name="BETFNDistributionHdrPurch">The distribution header to store (must be type Purchase and not yet stored)</param>
    /// <param name="OrdersToRelease">Returns a list of created order numbers that need to be released</param>
    internal procedure StorePurchaseDistribution(var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var OrdersToRelease: List of [Code[20]])
    var
        SourcePurchaseHeader: Record "Purchase Header";
        PurchMatrixDistributionValidationHelper: Codeunit "Purch Matrix Dist Helper";
        DistributionTypeHasToBePurchaseErr: Label 'Distribution Type has to be Purchase to create Direct Shipment Orders.';
    begin
        if BETFNDistributionHdrPurch."Allocation Type" <> BETFNDistributionHdrPurch."Allocation Type"::Purchase then
            Error(DistributionTypeHasToBePurchaseErr);

        BETFNDistributionHdrPurch.TestField(Stored, false);

        PurchMatrixDistributionValidationHelper.ValidateSourcePurchaseHeaderForStoreDistribution(BETFNDistributionHdrPurch, SourcePurchaseHeader);
        PurchMatrixDistributionValidationHelper.EnsureNoNegativeQuantitiesForStoreDistribution(BETFNDistributionHdrPurch);

        if not PurchMatrixDistributionValidationHelper.HasDistributionQuantitiesToStore(BETFNDistributionHdrPurch) then
            exit; // no error here, the process runs automatically

        this.ProcessDirectShipmentLinesForStoreDistribution(BETFNDistributionHdrPurch, SourcePurchaseHeader, OrdersToRelease);

        BETFNDistributionHdrPurch.Validate(Stored, true);

        this.OnBeforeModifyDistributionHeader_StorePurchaseDistribution(BETFNDistributionHdrPurch);

        BETFNDistributionHdrPurch.Modify(false);

        this.StoreDistributionEntry(BETFNDistributionHdrPurch);
    end;

    local procedure ProcessDirectShipmentLinesForStoreDistribution(var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; SourcePurchaseHeader: Record "Purchase Header"; var OrdersToRelease: List of [Code[20]])
    var
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
        NewOrderNo: Code[20];
    begin
        BETFNDistributionLinePurch.Reset();
        BETFNDistributionLinePurch.SetRange("Allocation Type", BETFNDistributionHdrPurch."Allocation Type");
        BETFNDistributionLinePurch.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionLinePurch.SetRange("Line Type", BETFNDistributionLinePurch."Line Type"::Branch);
        BETFNDistributionLinePurch.SetRange("Direct Shipment", true);
        BETFNDistributionLinePurch.SetRange("Purchase Order Created", false);

        if BETFNDistributionLinePurch.FindSet(true) then
            repeat
                NewOrderNo := this.ProcessBranchLineForStoreDistribution(BETFNDistributionLinePurch, SourcePurchaseHeader, BETFNDistributionHdrPurch);

                if NewOrderNo <> '' then begin
                    BETFNDistributionLinePurch.Validate("Purchase Order Created", true);
                    BETFNDistributionLinePurch.Validate("Document No.", NewOrderNo);

                    if not OrdersToRelease.Contains(NewOrderNo) then
                        OrdersToRelease.Add(NewOrderNo);
                end;

                BETFNDistributionLinePurch.Validate(Stored, true);

                this.OnBeforeModifyDistributionLine_StorePurchaseDistribution(BETFNDistributionHdrPurch, BETFNDistributionLinePurch);

                BETFNDistributionLinePurch.Modify(false);
            until BETFNDistributionLinePurch.Next() = 0;
    end;

    local procedure ProcessBranchLineForStoreDistribution(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"): Code[20]
    var
        BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch";
        POMErrorHelper: Codeunit "POM Error Helper";
        BranchRecordRef: RecordRef;
        SizeRecordRef: RecordRef;
        BranchFieldRef: FieldRef;
        SizeFieldRef: FieldRef;
        Size: Code[10];
        QtyToDistribute: Decimal;
        Qty: Text[30];
        FieldNo: Integer;
        NewOrderNo: Code[20];
    begin
        BETFNDistributionLinePurchSize.Reset();
        BETFNDistributionLinePurchSize.SetRange("Allocation Type", BETFNDistributionLinePurch."Allocation Type");
        BETFNDistributionLinePurchSize.SetRange("Distribution No.", BETFNDistributionLinePurch."Distribution No.");
        BETFNDistributionLinePurchSize.SetRange("Line Type", BETFNDistributionLinePurchSize."Line Type"::Size);
        BETFNDistributionLinePurchSize.SetRange("Attached to", BETFNDistributionLinePurch."Attached to");
        if not BETFNDistributionLinePurchSize.FindFirst() then
            POMErrorHelper.ThrowDistributionLineNotFoundError(BETFNDistributionLinePurch."Item No.", BETFNDistributionLinePurch.Colour, BETFNDistributionLinePurch."Size Run", BETFNDistributionLinePurch."Location Code");

        BranchRecordRef.GetTable(BETFNDistributionLinePurch);
        SizeRecordRef.GetTable(BETFNDistributionLinePurchSize);

        for FieldNo := BETFNDistributionLinePurch.FieldNo("Field 1") to BETFNDistributionLinePurch.FieldNo("Field 40") do begin
            Clear(Size);
            Clear(Qty);
            Clear(QtyToDistribute);

            BranchFieldRef := BranchRecordRef.Field(FieldNo);
            Qty := BranchFieldRef.Value();

            SizeFieldRef := SizeRecordRef.Field(FieldNo);
            Size := SizeFieldRef.Value();

            if Evaluate(QtyToDistribute, Qty) and (QtyToDistribute > 0) and (Size <> '') then
                NewOrderNo := this.CreatePurchaseOrder(Size, CopyStr(Qty, 1, 10), BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch);
        end;

        exit(NewOrderNo);
    end;

    local procedure CreatePurchaseOrder(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"): Code[20]
    var
        Location: Record Location;
        NewPurchaseHeader: Record "Purchase Header";
        SourcePurchaseLine: Record "Purchase Line";
        PurchMatrixDistributionValidationHelper: Codeunit "Purch Matrix Dist Helper";
        POMErrorHelper: Codeunit "POM Error Helper";
        DistributedQty: Decimal;
        QtyToDistribute: Decimal;
        LineNo: Integer;
    begin
        SourcePurchaseHeader.TestField(Status, SourcePurchaseHeader.Status::Released);

        // Mengenzeilen einfügen
        Clear(QtyToDistribute);
        Clear(DistributedQty);

        if not PurchMatrixDistributionValidationHelper.CanCreatePurchaseOrderBySizeAndQty(UsedSize, DistribQty, QtyToDistribute) then
            exit(NewPurchaseHeader."No.");

        Location.SetLoadFields(Code, Name, "Name 2", Address, City, "Post Code");
        if not Location.Get(BETFNDistributionLinePurch."Location Code") then
            POMErrorHelper.ThrowItemNotFoundError(BETFNDistributionLinePurch."Location Code");

        this.GetOrCreatePurchaseHeaderForDistribution(SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, Location, NewPurchaseHeader);
        LineNo := PurchMatrixDistributionValidationHelper.GetLastPurchaseLineNoForDocument(NewPurchaseHeader);

        this.SetSourcePurchaseLineFilterForCreatePurchaseOrder(UsedSize, DistribQty, BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader, SourcePurchaseLine);
        if SourcePurchaseLine.FindSet(true) then
            repeat
                SourcePurchaseLine.TestField("Quantity Received", 0);

                if QtyToDistribute > 0 then
                    this.TransferSourceLineToNewPurchaseLine(UsedSize, DistribQty, BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader, SourcePurchaseLine, QtyToDistribute, DistributedQty, LineNo);
            until SourcePurchaseLine.Next() = 0;

        exit(NewPurchaseHeader."No.");
    end;

    local procedure GetOrCreatePurchaseHeaderForDistribution(SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; Location: Record Location; var NewPurchaseHeader: Record "Purchase Header")
    var
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
    begin
        NewPurchaseHeader.Reset();
        NewPurchaseHeader.SetCurrentKey("BET FN Attached To Order");
        NewPurchaseHeader.SetRange("BET FN Attached To Order", BETFNDistributionHdrPurch."Source Document No.");
        NewPurchaseHeader.SetRange("Location Code", BETFNDistributionLinePurch."Location Code");

        this.OnAfterFilterNewPurchaseHeader_CreatePurchaseOrder(SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader);

        NewPurchaseHeader.ReadIsolation(NewPurchaseHeader.ReadIsolation::UpdLock);
        if not NewPurchaseHeader.FindFirst() then begin
            this.CreateNewPurchaseHeaderForDistribution(SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, Location, NewPurchaseHeader);
            exit;
        end;

        if NewPurchaseHeader.Status <> NewPurchaseHeader.Status::Open then
            ReleasePurchaseDocument.Reopen(NewPurchaseHeader);
    end;

    local procedure CreateNewPurchaseHeaderForDistribution(SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; Location: Record Location; var NewPurchaseHeader: Record "Purchase Header")
    begin
        NewPurchaseHeader.Init();
        NewPurchaseHeader := SourcePurchaseHeader;
        NewPurchaseHeader.Validate("No.", CopyStr(NewPurchaseHeader."No." + '-' + Location.Code, 1, MaxStrLen(NewPurchaseHeader."No.")));
        NewPurchaseHeader.Validate(Status, NewPurchaseHeader.Status::Open);
        NewPurchaseHeader.Insert(true);

        NewPurchaseHeader.Validate("Location Code", BETFNDistributionLinePurch."Location Code");
        NewPurchaseHeader.Validate("BET FN Attached To Order", SourcePurchaseHeader."No.");
        NewPurchaseHeader.Validate("BET FN Direct Order", true);
        NewPurchaseHeader.Validate("Ship-to Name", Location.Name);
        NewPurchaseHeader.Validate("Ship-to Name 2", Location."Name 2");
        NewPurchaseHeader.Validate("Ship-to Address", Location.Address);
        NewPurchaseHeader.Validate("Ship-to City", Location.City);
        NewPurchaseHeader.Validate("Ship-to Post Code", Location."Post Code");
        NewPurchaseHeader.Validate("No. Printed", 0);

        this.OnBeforeModifyNewPurchaseHeader_CreatePurchaseOrder(SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader);
        NewPurchaseHeader.Modify(false);
    end;

    local procedure SetSourcePurchaseLineFilterForCreatePurchaseOrder(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; NewPurchaseHeader: Record "Purchase Header"; var SourcePurchaseLine: Record "Purchase Line")
    begin
        SourcePurchaseLine.Reset();
        SourcePurchaseLine.SetCurrentKey("Document Type", "Document No.", Type, "No.");
        SourcePurchaseLine.SetRange("Document Type", SourcePurchaseHeader."Document Type");
        SourcePurchaseLine.SetRange("Document No.", SourcePurchaseHeader."No.");
        SourcePurchaseLine.SetRange(Type, SourcePurchaseLine.Type::Item);
        SourcePurchaseLine.SetRange("BET FN Size", UsedSize);
        SourcePurchaseLine.SetRange("No.", BETFNDistributionLinePurchSize."Item No.");
        SourcePurchaseLine.SetRange("BET FN Size Run", BETFNDistributionLinePurchSize."Size Run");
        SourcePurchaseLine.SetRange("BET FN Colour", BETFNDistributionLinePurchSize.Colour);
        SourcePurchaseLine.SetFilter(Quantity, '>%1', 0);

        this.OnAfterFilterSourcePurchaseLine_CreatePurchaseOrder(UsedSize, DistribQty, BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader, SourcePurchaseLine);
    end;

    local procedure TransferSourceLineToNewPurchaseLine(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; NewPurchaseHeader: Record "Purchase Header"; var SourcePurchaseLine: Record "Purchase Line"; var QtyToDistribute: Decimal; var DistributedQty: Decimal; var LineNo: Integer)
    var
        NewPurchaseLine: Record "Purchase Line";
        SavePurchaseLine: Record "Purchase Line";
    begin
        LineNo += 10000;

        Clear(NewPurchaseLine);
        NewPurchaseLine := SourcePurchaseLine;
        NewPurchaseLine.Validate("Document No.", NewPurchaseHeader."No.");
        NewPurchaseLine.Validate("Location Code", BETFNDistributionLinePurch."Location Code");
        NewPurchaseLine.Validate("Line No.", LineNo);

        SavePurchaseLine := SourcePurchaseLine;
        SourcePurchaseLine.SuspendStatusCheck(true);

        if SourcePurchaseLine.Quantity >= QtyToDistribute then begin
            NewPurchaseLine.Validate(Quantity, QtyToDistribute);
            SourcePurchaseLine.Validate(Quantity, SourcePurchaseLine.Quantity - QtyToDistribute);
            DistributedQty := QtyToDistribute;
            QtyToDistribute := 0;
        end else begin
            NewPurchaseLine.Validate(Quantity, SourcePurchaseLine.Quantity);
            SourcePurchaseLine.Validate(Quantity, 0);
            QtyToDistribute := QtyToDistribute - NewPurchaseLine.Quantity;
            DistributedQty := DistributedQty + NewPurchaseLine.Quantity;
        end;

        if SourcePurchaseLine."Direct Unit Cost" <> SavePurchaseLine."Direct Unit Cost" then
            SourcePurchaseLine.Validate("Direct Unit Cost", SavePurchaseLine."Direct Unit Cost");

        if SourcePurchaseLine."Line Discount %" <> SavePurchaseLine."Line Discount %" then
            SourcePurchaseLine.Validate("Line Discount %", SavePurchaseLine."Line Discount %");

        this.OnBeforeModifySourcePurchaseLine_CreatePurchaseOrder(UsedSize, DistribQty, BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader, SavePurchaseLine, SourcePurchaseLine);
        SourcePurchaseLine.Modify(false);

        NewPurchaseLine.Validate("BET FN Attached To Order No", SourcePurchaseHeader."No.");

        if NewPurchaseLine."Direct Unit Cost" <> SourcePurchaseLine."Direct Unit Cost" then
            NewPurchaseLine.Validate("Direct Unit Cost", SourcePurchaseLine."Direct Unit Cost");

        if NewPurchaseLine."Line Discount %" <> SourcePurchaseLine."Line Discount %" then
            NewPurchaseLine.Validate("Line Discount %", SourcePurchaseLine."Line Discount %");

        this.OnBeforeInsertNewPurchaseLine_CreatePurchaseOrder(UsedSize, DistribQty, BETFNDistributionLinePurchSize, SourcePurchaseHeader, BETFNDistributionLinePurch, BETFNDistributionHdrPurch, NewPurchaseHeader, SavePurchaseLine, SourcePurchaseLine, NewPurchaseLine);
        NewPurchaseLine.Insert(true);
    end;

    local procedure StoreDistributionEntry(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    var
        BETFNDistributionEntry: Record "BET FN Distribution Entry";
        BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch";
        DistributionEntryNo: Integer;
    begin
        if not BETFNDistributionHdrPurch.Stored then
            exit;

        BETFNDistributionEntry.Reset();
        BETFNDistributionEntry.SetCurrentKey("Distribution No.");
        BETFNDistributionEntry.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionEntry.SetRange("Allocation Type", BETFNDistributionHdrPurch."Allocation Type");

        if not BETFNDistributionEntry.IsEmpty() then
            BETFNDistributionEntry.DeleteAll(true);

        BETFNDistributionLinePurchSize.Reset();
        BETFNDistributionLinePurchSize.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", Ranking, "Line No.", "Attached to");
        BETFNDistributionLinePurchSize.SetRange("Allocation Type", BETFNDistributionHdrPurch."Allocation Type");
        BETFNDistributionLinePurchSize.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionLinePurchSize.SetRange("Line Type", BETFNDistributionLinePurchSize."Line Type"::Size);

        if not BETFNDistributionLinePurchSize.FindSet(false) then
            exit;

        repeat
            this.StoreDistributionEntryForSizeLine(BETFNDistributionHdrPurch, BETFNDistributionLinePurchSize, DistributionEntryNo);
        until BETFNDistributionLinePurchSize.Next() = 0;
    end;

    local procedure StoreDistributionEntryForSizeLine(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; var DistributionEntryNo: Integer)
    var
        BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch";
    begin
        BETFNDistributionLinePurch.Reset();
        BETFNDistributionLinePurch.SetRange("Allocation Type", BETFNDistributionHdrPurch."Allocation Type");
        BETFNDistributionLinePurch.SetRange("Distribution No.", BETFNDistributionHdrPurch."No.");
        BETFNDistributionLinePurch.SetFilter("Line Type", '%1|%2|%3', BETFNDistributionLinePurch."Line Type"::Branch, BETFNDistributionLinePurch."Line Type"::Hold, BETFNDistributionLinePurch."Line Type"::Rest);
        BETFNDistributionLinePurch.SetRange("Attached to", BETFNDistributionLinePurchSize."Attached to");

        if not BETFNDistributionLinePurch.FindSet(false) then
            exit;

        repeat
            this.StoreDistributionEntryForBranchLine(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, BETFNDistributionLinePurchSize, DistributionEntryNo);
        until BETFNDistributionLinePurch.Next() = 0;
    end;

    local procedure StoreDistributionEntryForBranchLine(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; var DistributionEntryNo: Integer)
    var
        DistributionLinePurchaseRecordRef: RecordRef;
        DistributionLinePurchaseSizeRecordRef: RecordRef;
        Size: Code[10];
        FieldNo: Integer;
    begin
        DistributionLinePurchaseRecordRef.GetTable(BETFNDistributionLinePurch);
        DistributionLinePurchaseSizeRecordRef.GetTable(BETFNDistributionLinePurchSize);

        for FieldNo := BETFNDistributionLinePurchSize.FieldNo("Field 1") to BETFNDistributionLinePurchSize.FieldNo("Field 40") do begin
            Size := Format(DistributionLinePurchaseSizeRecordRef.Field(FieldNo));

            if Size = '' then
                break;

            this.CreateDistributionEntry(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, Format(DistributionLinePurchaseRecordRef.Field(FieldNo)), Size, DistributionEntryNo)
        end;
    end;

    local procedure CreateDistributionEntry(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; QtyToDistribute: Code[10]; SizeToDistribute: Code[10]; var DistributionEntryNo: Integer)
    var
        BETFNDistributionEntry: Record "BET FN Distribution Entry";
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        POMErrorHelper: Codeunit "POM Error Helper";
        InitialDistribution: Boolean;
        Qty: Decimal;
    begin
        BETFNDistributionHdrPurch.TestField("Allocation Type", BETFNDistributionHdrPurch."Allocation Type"::Purchase);

        if not Evaluate(Qty, QtyToDistribute) then
            Qty := 0;

        if (Qty <= 0) or (SizeToDistribute = '') then
            exit;

        if DistributionEntryNo = 0 then begin
            BETFNDistributionEntry.Reset();
            BETFNDistributionEntry.ReadIsolation(BETFNDistributionHdrPurch.ReadIsolation::UpdLock);

            if BETFNDistributionEntry.FindLast() then
                DistributionEntryNo := BETFNDistributionEntry."Entry No.";
        end;

        DistributionEntryNo += 1;

        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", BETFNDistributionLinePurch."Item No.");
        ItemVariant.SetRange("BET FN Size Run", BETFNDistributionLinePurch."Size Run");
        ItemVariant.SetRange("BET FN Size", SizeToDistribute);
        ItemVariant.SetRange("BET FN Colour", BETFNDistributionLinePurch.Colour);
        if not ItemVariant.FindFirst() then
            POMErrorHelper.ThrowItemVariantNotFoundError(BETFNDistributionLinePurch."Item No.", BETFNDistributionLinePurch.Colour);

        //Initialverteilung
        BETFNDistributionEntry.Reset();
        BETFNDistributionEntry.SetCurrentKey("Item No.", "Variant Code", "Distribution No.");
        BETFNDistributionEntry.SetRange("Item No.", BETFNDistributionLinePurch."Item No.");
        BETFNDistributionEntry.SetRange("Variant Code", ItemVariant.Code);
        BETFNDistributionEntry.SetFilter("Distribution No.", '<>%1', BETFNDistributionLinePurch."Distribution No.");

        this.OnAfterFilterDistributionEntry_CreateDistributionEntry(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, ItemVariant, BETFNDistributionEntry);

        InitialDistribution := BETFNDistributionEntry.IsEmpty();

        BETFNDistributionEntry.Reset();
        BETFNDistributionEntry.Init();
        BETFNDistributionEntry.Validate("Entry No.", DistributionEntryNo);
        BETFNDistributionEntry.Validate("Allocation Type", BETFNDistributionLinePurch."Allocation Type");
        BETFNDistributionEntry.Validate("Distribution No.", BETFNDistributionLinePurch."Distribution No.");
        BETFNDistributionEntry.Validate("Distribution Line Type", BETFNDistributionLinePurch."Line Type");
        BETFNDistributionEntry.Validate("Distribution Line No.", BETFNDistributionLinePurch."Line No.");

        if BETFNDistributionLinePurch."Line Type" = BETFNDistributionLinePurch."Line Type"::Branch then
            BETFNDistributionEntry.Validate("Location Code", BETFNDistributionLinePurch."Location Code")
        else
            BETFNDistributionEntry.Validate("Location Code", BETFNDistributionLinePurch."Distribute from Location Code");

        BETFNDistributionEntry.Validate("Distribute from Location Code", BETFNDistributionLinePurch."Distribute from Location Code");
        BETFNDistributionEntry.Validate("Item No.", BETFNDistributionLinePurch."Item No.");
        BETFNDistributionEntry.Validate("Variant Code", ItemVariant.Code);
        BETFNDistributionEntry.Validate(Colour, ItemVariant."BET FN Colour");
        BETFNDistributionEntry.Validate("Size Run", ItemVariant."BET FN Size Run");
        BETFNDistributionEntry.Validate(Size, ItemVariant."BET FN Size");
        BETFNDistributionEntry.Validate(Quantity, Qty);

        BETFNDistributionEntry.Validate(Ranking, BETFNDistributionLinePurch.Ranking);
        BETFNDistributionEntry.Validate("Ranking %", BETFNDistributionLinePurch."Ranking %");
        BETFNDistributionEntry.Validate("Packing Units", BETFNDistributionLinePurch."Packing Units");
        BETFNDistributionEntry.Validate("Qty. (Distributed)", BETFNDistributionLinePurch."Qty. (Distributed)");
        BETFNDistributionEntry.Validate("Direct Shipment", BETFNDistributionLinePurch."Direct Shipment");
        BETFNDistributionEntry.Validate("Purchase Order Created", BETFNDistributionLinePurch."Purchase Order Created");
        BETFNDistributionEntry.Validate("Transfer Order Created", BETFNDistributionLinePurch."Transfer Order Created");
        BETFNDistributionEntry.Validate("Document No.", BETFNDistributionLinePurch."Document No.");
        BETFNDistributionEntry.Validate(Stored, BETFNDistributionLinePurch.Stored);
        BETFNDistributionEntry.Validate("Shop Class Code", BETFNDistributionLinePurch."Shop Class Code");
        BETFNDistributionEntry.Validate(Category, BETFNDistributionLinePurch.Category);
        BETFNDistributionEntry.Validate("Initial Distribution", InitialDistribution);

        BETFNDistributionEntry.Validate("Source Type", Database::"Purchase Line");
        BETFNDistributionEntry.Validate("Source Subtype", BETFNDistributionEntry."Source Subtype"::Order);
        BETFNDistributionEntry.Validate("Source No.", BETFNDistributionHdrPurch."Source Document No.");
        BETFNDistributionEntry.Validate("Origin Order No.", BETFNDistributionHdrPurch."Source Document No.");

        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %");
        PurchaseLine.SetRange("Document Type", BETFNDistributionEntry."Source Subtype");
        PurchaseLine.SetRange("Document No.", BETFNDistributionEntry."Source No.");
        PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
        PurchaseLine.SetRange("No.", BETFNDistributionEntry."Item No.");
        PurchaseLine.SetRange("Variant Code", BETFNDistributionEntry."Variant Code");

        this.OnAfterFilterPurchaseLine_CreateDistributionEntry(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, ItemVariant, BETFNDistributionEntry, PurchaseLine);

        if PurchaseLine.FindFirst() then begin
            BETFNDistributionEntry.Validate("Gross Sales Price (LCY)", PurchaseLine."BET FN Gross Sales Price LCY");
            BETFNDistributionEntry.Validate("Expected Receipt Date", PurchaseLine."Expected Receipt Date");
            BETFNDistributionEntry.Validate("Unit Cost (LCY)", PurchaseLine."Unit Cost (LCY)");

            this.OnAfterSetFieldsFromPurchaseLine_CreateDistributionEntry(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, ItemVariant, PurchaseLine, BETFNDistributionEntry);
        end;

        BETFNDistributionEntry.Validate("Registering Date", WorkDate());
        BETFNDistributionEntry.Validate("Registering Time", Time());

        this.OnBeforeInsertDistributionEntry_CreateDistributionEntry(BETFNDistributionLinePurch, BETFNDistributionHdrPurch, ItemVariant, BETFNDistributionEntry);

        BETFNDistributionEntry.Insert(false);
    end;

    /// <summary>
    /// Checks if distributions should be created for a purchase header.
    /// Returns true only if matrix input is not completed and no matrix entries exist.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header to check</param>
    /// <returns>True if distributions should be created, false otherwise</returns>
    internal procedure CheckCreateDistributions(PurchaseHeader: Record "Purchase Header"): Boolean
    var
        PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry";
    begin
        if PurchaseHeader."BET FN Matrix Input Completed" then
            exit(false);

        PurchaseOrderMatrixEntry.Reset();
        PurchaseOrderMatrixEntry.SetRange("Source Type", PurchaseHeader."Document Type");
        PurchaseOrderMatrixEntry.SetRange("Source No.", PurchaseHeader."No.");

        exit(PurchaseOrderMatrixEntry.IsEmpty());
    end;

    /// <summary>
    /// Creates temporary matrix headers for a purchase line.
    /// Creates one header per colour assigned to the item and size run combination.
    /// </summary>
    /// <param name="PurchaseHeader">The purchase header</param>
    /// <param name="PurchaseLine">The purchase line to create headers for (must be type Item)</param>
    /// <param name="TempPurchMatrixHeader">Returns the created temporary matrix headers</param>
    internal procedure CreateMatrixHeaders(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempPurchMatrixHeader: Record "Purch Matrix Header" temporary)
    var
        PurchaseOrderMatrixSetup: Record "Purchase Order Matrix Setup";
        UserSetup: Record "User Setup";
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        POMErrorHelper: Codeunit "POM Error Helper";
        NextEntryNo: Integer;
    begin
        if not UserSetup.Get(UserId()) then
            POMErrorHelper.ThrowUserSetupNotFoundError(CopyStr(UserId(), 1, 50));
        UserSetup.TestField("BET FN Allow Mtx. Recording");

        PurchaseOrderMatrixSetup.SetLoadFields("Matrix Recording by Sliding");
        if not PurchaseOrderMatrixSetup.Get() then
            POMErrorHelper.ThrowSetupNotFoundError();

        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.");

        BETFNColoursAssigned.Reset();
        BETFNColoursAssigned.SetRange("Item No.", PurchaseLine."No.");
        BETFNColoursAssigned.SetLoadFields("Colour Code");
        BETFNColoursAssigned.FindSet(false);    // must exist

        NextEntryNo := this.GetNextPurchMatrixHeaderEntryNo(PurchaseHeader."Document Type", PurchaseHeader."No.", TempPurchMatrixHeader);

        repeat
            Clear(TempPurchMatrixHeader);
            TempPurchMatrixHeader."Source Type" := PurchaseLine."Document Type";
            TempPurchMatrixHeader."Source No." := PurchaseLine."Document No.";
            TempPurchMatrixHeader."Entry No." := NextEntryNo;
            TempPurchMatrixHeader."Matrix Recording by Sliding" := PurchaseOrderMatrixSetup."Matrix Recording by Sliding";
            TempPurchMatrixHeader."Buy-from Vendor No." := PurchaseHeader."Buy-from Vendor No.";
            TempPurchMatrixHeader."Location Code" := PurchaseHeader."Location Code";
            TempPurchMatrixHeader."Season Code" := PurchaseHeader."BET FN Order Season";
            TempPurchMatrixHeader."Item No." := PurchaseLine."No.";
            TempPurchMatrixHeader."Division Code" := PurchaseLine."BET FN Division";
            TempPurchMatrixHeader."Main Waregroup Code" := PurchaseLine."BET FN Main Waregroup";
            TempPurchMatrixHeader."Item Category Code" := PurchaseLine."Item Category Code";
            TempPurchMatrixHeader."Brand Code" := PurchaseLine."BET FN Brand";
            TempPurchMatrixHeader."Colour" := BETFNColoursAssigned."Colour Code";
            TempPurchMatrixHeader."Expected Receipt Date" := PurchaseLine."Expected Receipt Date";
            TempPurchMatrixHeader."Distribution Direction" := PurchaseHeader."BET FN Distribution Direction";
            TempPurchMatrixHeader."Matrix Recording Type" := PurchaseHeader."BET FN Matrix Recording Type";
            TempPurchMatrixHeader."Distribution Type" := TempPurchMatrixHeader."Distribution Type"::"Weight (Location)";

            this.OnBeforeInsertPurchaseMatrixHeader(PurchaseLine, TempPurchMatrixHeader, UserSetup);

            TempPurchMatrixHeader.Insert(false);

            NextEntryNo += 1;
        until BETFNColoursAssigned.Next() = 0;

        TempPurchMatrixHeader.Reset();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchaseOrderMatrixEntries(PurchMatrixHeader: Record "Purch Matrix Header"; var PurchaseOrderMatrixEntrySource: Record "Purchase Order Matrix Entry"; var PurchaseOrderMatrixEntryTarget: Record "Purchase Order Matrix Entry"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitializePurchaseMatrix(PurchaseLine: Record "Purchase Line"; var PurchMatrixHeaderSlide: Record "Purch Matrix Header"; var PurchMatrixHeader: Record "Purch Matrix Header"; UserSetup: Record "User Setup"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchaseMatrixHeader(PurchaseLine: Record "Purchase Line"; var PurchMatrixHeader: Record "Purch Matrix Header"; var UserSetup: Record "User Setup")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDeletePurchMatrixHeadersForPurchaseHeader_AfterSetFilters(PurchaseHeader: Record "Purchase Header"; var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDeletePurchMatrixLinesForPurchaseHeader_AfterSetFilters(PurchaseHeader: Record "Purchase Header"; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDeletePurchMatrixEntriesForPurchaseHeader_AfterSetFilters(PurchaseHeader: Record "Purchase Header"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDeletePurchMatrixEntriesForPurchaseLine_AfterSetFilters(PurchaseLine: Record "Purchase Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPurchaseLineFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetTempDistributionHeaderFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var TempBETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch" temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPurchaseMatrixEntryFilter_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetPurchaseMatrixData_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; PurchMatrixHeader: Record "Purch Matrix Header"; var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDistributionHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertDistributionHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCreateNewHeader_CreateDistribHeaderFromPurchOrder(PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; xPurchaseLine: Record "Purchase Line"; var CreateNewHeader: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyDistributionLine_StorePurchaseDistribution(BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyDistributionHeader_StorePurchaseDistribution(var BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterNewPurchaseHeader_CreatePurchaseOrder(SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var NewPurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyNewPurchaseHeader_CreatePurchaseOrder(SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; var NewPurchaseHeader: Record "Purchase Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSourcePurchaseLine_CreatePurchaseOrder(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; NewPurchaseHeader: Record "Purchase Header"; var SourcePurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySourcePurchaseLine_CreatePurchaseOrder(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; NewPurchaseHeader: Record "Purchase Header"; SavePurchaseLine: Record "Purchase Line"; var SourcePurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewPurchaseLine_CreatePurchaseOrder(UsedSize: Code[10]; DistribQty: Code[10]; BETFNDistributionLinePurchSize: Record "BET FN Distribution Line Purch"; SourcePurchaseHeader: Record "Purchase Header"; BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; NewPurchaseHeader: Record "Purchase Header"; SavePurchaseLine: Record "Purchase Line"; SourcePurchaseLine: Record "Purchase Line"; var NewPurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterDistributionEntry_CreateDistributionEntry(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; ItemVariant: Record "Item Variant"; var BETFNDistributionEntry: Record "BET FN Distribution Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchaseLine_CreateDistributionEntry(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; ItemVariant: Record "Item Variant"; BETFNDistributionEntry: Record "BET FN Distribution Entry"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFieldsFromPurchaseLine_CreateDistributionEntry(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; ItemVariant: Record "Item Variant"; PurchaseLine: Record "Purchase Line"; var BETFNDistributionEntry: Record "BET FN Distribution Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDistributionEntry_CreateDistributionEntry(BETFNDistributionLinePurch: Record "BET FN Distribution Line Purch"; BETFNDistributionHdrPurch: Record "BET FN Distribution Hdr Purch"; ItemVariant: Record "Item Variant"; var BETFNDistributionEntry: Record "BET FN Distribution Entry")
    begin
    end;

    /// <summary>
    /// Integration event fired after filters are set and before entries are retrieved.
    /// Allows subscribers to modify filters on the matrix entry record.
    /// </summary>
    /// <param name="PurchaseOrderMatrixEntry">The matrix entry record with filters already set</param>
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetPurchMatrixEntries_AfterSetFilters(var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    /// <summary>
    /// Integration event fired after filters are set and before lines are retrieved.
    /// Allows subscribers to modify filters on the matrix line record.
    /// </summary>
    /// <param name="PurchMatrixLine">The matrix line record with filters already set</param>
    [IntegrationEvent(false, false)]
    internal procedure OnBeforeGetPurchMatrixLines_AfterSetFilters(var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeletePurchMatrixEntries_AfterSetFilters(var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeletePurchMatrixLines_AfterSetFilters(var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeletePurchMatrixHeaders_AfterSetFilters(var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckIfPurchMatrixHeadersExist_AfterSetFilters(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixHeader: Record "Purch Matrix Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckIfPurchMatrixLinesExist_AfterSetFilters(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchMatrixLine: Record "Purch Matrix Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckIfPurchMatrixEntriesExist_AfterSetFilters(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchaseOrderMatrixEntry: Record "Purchase Order Matrix Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckIfPurchaseOrderMatrixIsLocked_AfterSetFilters(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnDeletePurchaseOrderMatrixRecordingLock_AfterSetFilters(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePurchaseOrderMatrixRecordingLock_BeforeInsert(PurchMatrixSourceType: Enum "Purch Matrix Source Type"; VariantRecord: Variant; var PurchOrderMatrixRecLock: Record "Purch Order Matrix Rec Lock")
    begin
    end;
}
