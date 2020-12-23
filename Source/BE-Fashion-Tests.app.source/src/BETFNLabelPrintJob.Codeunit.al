// [FEATURE] [LPJ]
codeunit 92023 "BET FN Label Print Job"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        LibraryLabelPrintJob: Codeunit "BET FN Library - Lbl Prnt Job";
        IsInitialized_G: Boolean;

    [Test]
    procedure CreateLabelPrintJob()
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // beterna THK 23.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create Label Print Job with fashion items

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [WHEN] Create Label Print Job
        LibraryLabelPrintJob.CreateLabelPrintJob(LabelPrintJobHeader);

        // [THEN] Verify Label Print Job
        LabelPrintJobHeader.TestField("Label Type");
        // LabelPrintJobHeader.TestField("Printer Name");

        LabelPrintJobLine.Reset();
        LabelPrintJobLine.SetRange("Document No.", LabelPrintJobHeader."No.");
        LabelPrintJobLine.FindSet(true, false);
        repeat
            LabelPrintJobLine.TestField("Item No.");
            LabelPrintJobLine.TestField("Variant Code");
            LabelPrintJobLine.TestField(Colour);
            LabelPrintJobLine.TestField("Size Run");
            LabelPrintJobLine.TestField(Size);
            LabelPrintJobLine.TestField("Print Size");
            LabelPrintJobLine.TestField(Quantity);
        until LabelPrintJobLine.Next() = 0;
    end;

    [Test]
    procedure LabelPrintJobDeletion()
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        LabelPrintJobHeader2: Record "BET FN Label Print Job Header";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
        LabelPrintJobTrackingLine: Record "BET FN Label Print Job Trkg Ln";
        DelIncompleteErr: Label 'Deletion incomplete';
    begin
        // beterna THK 23.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create and Delete Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob.CreateLabelPrintJob(LabelPrintJobHeader);

        // [WHEN] Delete Label Print Job
        LabelPrintJobHeader2 := LabelPrintJobHeader;
        LabelPrintJobHeader.Delete(true);

        // [THEN] Check that Label Print Job is deleted
        if LabelPrintJobHeader.Get(LabelPrintJobHeader."No.") then
            Error(DelIncompleteErr);

        LabelPrintJobLine.Reset();
        LabelPrintJobLine.SetRange("Document No.", LabelPrintJobHeader2."No.");
        if not LabelPrintJobLine.IsEmpty then
            Error(DelIncompleteErr);

        LabelPrintJobTrackingLine.Reset();
        LabelPrintJobTrackingLine.SetRange("Document No.", LabelPrintJobHeader2."No.");
        if not LabelPrintJobTrackingLine.IsEmpty then
            Error(DelIncompleteErr);
    end;

    [Test]
    procedure CreateAndReleaseLabelPrintJob()
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create and Release Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob.CreateLabelPrintJob(LabelPrintJobHeader);

        // [WHEN] Release Label Print Job
        LibraryLabelPrintJob.ReleaseLabelPrintJob(LabelPrintJobHeader);

        // [THEN] Check that Label Print Job is released
        LabelPrintJobHeader.TestField(Status, LabelPrintJobHeader.Status::Released);

        LabelPrintJobLine.Reset();
        LabelPrintJobLine.SetRange("Document No.", LabelPrintJobHeader."No.");
        LabelPrintJobLine.SetFilter(Status, '<>%1', LabelPrintJobLine.Status::Released);
        if LabelPrintJobLine.FindFirst() then
            LabelPrintJobLine.TestField(Status, LabelPrintJobLine.Status::Released);
    end;

    [Test]
    procedure ReOpenLabelPrintJob()
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create,Release and Reopen Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob.CreateLabelPrintJob(LabelPrintJobHeader);

        // [GIVEN] Release Label Print Job
        LibraryLabelPrintJob.ReleaseLabelPrintJob(LabelPrintJobHeader);

        // [WHEN] ReOpen Label Print Job
        LibraryLabelPrintJob.ReOpenLabelPrintJob(LabelPrintJobHeader);

        // [THEN] Check that Label Print Job is reopened
        LabelPrintJobHeader.TestField(Status, LabelPrintJobHeader.Status::Open);

        LabelPrintJobLine.Reset();
        LabelPrintJobLine.SetRange("Document No.", LabelPrintJobHeader."No.");
        LabelPrintJobLine.SetFilter(Status, '<>%1', LabelPrintJobLine.Status::Open);
        if LabelPrintJobLine.FindFirst() then
            LabelPrintJobLine.TestField(Status, LabelPrintJobLine.Status::Open);
    end;

    [HandlerFunctions('ItemLabelReportHandler')] // ItemLabelRequestPageHandler
    [Test]
    procedure PrintLabelPrintJob()
    var
        LabelPrintJobHeader: Record "BET FN Label Print Job Header";
        LabelPrintJobLine: Record "BET FN Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create,Release and Print Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob.CreateLabelPrintJob(LabelPrintJobHeader);

        // [GIVEN] Release Label Print Job
        LibraryLabelPrintJob.ReleaseLabelPrintJob(LabelPrintJobHeader);

        // [WHEN] Print Label Print Job
        Commit();
        LibraryLabelPrintJob.PrintLabelPrintJob(LabelPrintJobHeader);
        LabelPrintJobHeader.get(LabelPrintJobHeader."No.");

        // [THEN] Check that Label Print Job is printed
        LabelPrintJobHeader.TestField(Status, LabelPrintJobHeader.Status::Printed);

        LabelPrintJobLine.Reset();
        LabelPrintJobLine.SetRange("Document No.", LabelPrintJobHeader."No.");
        LabelPrintJobLine.SetFilter(Status, '<>%1', LabelPrintJobLine.Status::Printed);
        if LabelPrintJobLine.FindFirst() then
            LabelPrintJobLine.TestField(Status, LabelPrintJobLine.Status::Printed);
    end;

    #region handler

    [ReportHandler]
    procedure ItemLabelReportHandler(var ItemLabel: Report "BET FN Item Label")
    begin
        ;
        //ItemLabel_PR.
    end;

    [RequestPageHandler]
    procedure ItemLabelRequestPageHandler(var ItemLabel: TestRequestPage "BET FN Item Label")
    begin
        ;
    end;

    #endregion handler

    procedure Initialize()
    var
        InitializeBeFashion: Codeunit "BET FN Initialize BE-Fashion";
        CreateFashionDemoData: Codeunit "BET FN Create FN Demo Data";
    begin
        if IsInitialized_G then
            exit;

        // Create FN Demo Data
        CreateFashionDemoData.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion.EnableDefaultFNChecks();

        IsInitialized_G := true;
    end;
}

