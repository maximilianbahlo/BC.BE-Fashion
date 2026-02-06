namespace BeTerna.Fashion.Test.Warehouse;

using BeTerna.Fashion.Test.LazySetup;
// [FEATURE] [label-print-job]
codeunit 92023 "BET FN Label Print Job"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    trigger OnRun()
    begin
    end;

    var
        BETFNLibraryLblPrntJob: Codeunit "BET FN Library - Lbl Prnt Job";
        IsInitialized: Boolean;

    [Test]
    procedure CreateLabelPrintJob()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // [FEATURE] [label-print-job]
        // [SCENARIO] Create Label Print Job with fashion items

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [WHEN] Create Label Print Job
        BETFNLibraryLblPrntJob.CreateLabelPrintJob(BETFNLabelPrintJobHeader);

        // [THEN] Verify Label Print Job
        BETFNLabelPrintJobHeader.TestField("Label Type");
        // LabelPrintJobHeader.TestField("Printer Name");

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
        BETFNLabelPrintJobLine.FindSet(true);
        repeat
            BETFNLabelPrintJobLine.TestField("Item No.");
            BETFNLabelPrintJobLine.TestField("Variant Code");
            BETFNLabelPrintJobLine.TestField(Colour);
            BETFNLabelPrintJobLine.TestField("Size Run");
            BETFNLabelPrintJobLine.TestField(Size);
            BETFNLabelPrintJobLine.TestField("Print Size");
            BETFNLabelPrintJobLine.TestField(Quantity);
        until BETFNLabelPrintJobLine.Next() = 0;
    end;

    [Test]
    procedure LabelPrintJobDeletion()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobHeader2: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
        BETFNLabelPrintJobTrkgLn: Record "BET FN Label Print Job Trkg Ln";
        DelIncompleteErr: Label 'Deletion incomplete';
    begin
        // [FEATURE] [label-print-job]
        // [SCENARIO] Create and Delete Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        BETFNLibraryLblPrntJob.CreateLabelPrintJob(BETFNLabelPrintJobHeader);

        // [WHEN] Delete Label Print Job
        BETFNLabelPrintJobHeader2 := BETFNLabelPrintJobHeader;
        BETFNLabelPrintJobHeader.Delete(true);

        // [THEN] Check that Label Print Job is deleted
        if BETFNLabelPrintJobHeader.Get(BETFNLabelPrintJobHeader."No.") then
            Error(DelIncompleteErr);

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader2."No.");
        if not BETFNLabelPrintJobLine.IsEmpty() then
            Error(DelIncompleteErr);

        BETFNLabelPrintJobTrkgLn.Reset();
        BETFNLabelPrintJobTrkgLn.SetRange("Document No.", BETFNLabelPrintJobHeader2."No.");
        if not BETFNLabelPrintJobTrkgLn.IsEmpty() then
            Error(DelIncompleteErr);
    end;

    [Test]
    procedure CreateAndReleaseLabelPrintJob()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // [FEATURE] [label-print-job]
        // [SCENARIO] Create and Release Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        BETFNLibraryLblPrntJob.CreateLabelPrintJob(BETFNLabelPrintJobHeader);

        // [WHEN] Release Label Print Job
        BETFNLibraryLblPrntJob.ReleaseLabelPrintJob(BETFNLabelPrintJobHeader);

        // [THEN] Check that Label Print Job is released
        BETFNLabelPrintJobHeader.TestField(Status, BETFNLabelPrintJobHeader.Status::Released);

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
        BETFNLabelPrintJobLine.SetFilter(Status, '<>%1', BETFNLabelPrintJobLine.Status::Released);
        if BETFNLabelPrintJobLine.FindFirst() then
            BETFNLabelPrintJobLine.TestField(Status, BETFNLabelPrintJobLine.Status::Released);
    end;

    [Test]
    procedure ReOpenLabelPrintJob()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // [FEATURE] [label-print-job]
        // [SCENARIO] Create,Release and Reopen Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        BETFNLibraryLblPrntJob.CreateLabelPrintJob(BETFNLabelPrintJobHeader);

        // [GIVEN] Release Label Print Job
        BETFNLibraryLblPrntJob.ReleaseLabelPrintJob(BETFNLabelPrintJobHeader);

        // [WHEN] ReOpen Label Print Job
        BETFNLibraryLblPrntJob.ReOpenLabelPrintJob(BETFNLabelPrintJobHeader);

        // [THEN] Check that Label Print Job is reopened
        BETFNLabelPrintJobHeader.TestField(Status, BETFNLabelPrintJobHeader.Status::Open);

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
        BETFNLabelPrintJobLine.SetFilter(Status, '<>%1', BETFNLabelPrintJobLine.Status::Open);
        if BETFNLabelPrintJobLine.FindFirst() then
            BETFNLabelPrintJobLine.TestField(Status, BETFNLabelPrintJobLine.Status::Open);
    end;

    [HandlerFunctions('ItemLabelReportHandler')] // ItemLabelRequestPageHandler
    [Test]
    procedure PrintLabelPrintJob()
    var
        BETFNLabelPrintJobHeader: Record "BET FN Label Print Job Header";
        BETFNLabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // [FEATURE] [label-print-job]
        // [SCENARIO] Create,Release and Print Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        BETFNLibraryLblPrntJob.CreateLabelPrintJob(BETFNLabelPrintJobHeader);

        // [GIVEN] Release Label Print Job
        BETFNLibraryLblPrntJob.ReleaseLabelPrintJob(BETFNLabelPrintJobHeader);

        // [WHEN] Print Label Print Job
        Commit();
        BETFNLibraryLblPrntJob.PrintLabelPrintJob(BETFNLabelPrintJobHeader);
        BETFNLabelPrintJobHeader.Get(BETFNLabelPrintJobHeader."No.");

        // [THEN] Check that Label Print Job is printed
        BETFNLabelPrintJobHeader.TestField(Status, BETFNLabelPrintJobHeader.Status::Printed);

        BETFNLabelPrintJobLine.Reset();
        BETFNLabelPrintJobLine.SetRange("Document No.", BETFNLabelPrintJobHeader."No.");
        BETFNLabelPrintJobLine.SetFilter(Status, '<>%1', BETFNLabelPrintJobLine.Status::Printed);
        if BETFNLabelPrintJobLine.FindFirst() then
            BETFNLabelPrintJobLine.TestField(Status, BETFNLabelPrintJobLine.Status::Printed);
    end;

    #region handlers

    [ReportHandler]
    procedure ItemLabelReportHandler(var BETFNItemLabel: Report "BET FN Item Label")
    begin
    end;

    [RequestPageHandler]
    procedure ItemLabelRequestPageHandler(var BETFNItemLabel: TestRequestPage "BET FN Item Label")
    begin
    end;

    #endregion handlers

    procedure Initialize()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        LibraryERM: Codeunit "Library - ERM";
        BETFNLazySetup: Codeunit "BET FN Lazy Setup";
        BETFNFashionInitialize: Codeunit "BET FN Fashion Initialize";
    begin
        if IsInitialized then
            exit;

        // Execute standard data creation common for every Test
        BETFNLazySetup.Run();

        // No Series
        BETFNFashionSetup.Get();
        BETFNFashionSetup.Validate("Label Print Job Nos.", LibraryERM.CreateNoSeriesCode());
        BETFNFashionSetup.Modify();

        // Enable fashion default setup
        BETFNFashionInitialize.EnableDefaultFNChecks();

        IsInitialized := true;
    end;
}

