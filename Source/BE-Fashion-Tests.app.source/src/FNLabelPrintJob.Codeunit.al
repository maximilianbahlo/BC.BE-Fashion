codeunit 92023 "FN Label Print Job"
{
    Subtype = Test;
    TestPermissions = NonRestrictive;

    trigger OnRun()
    begin
    end;

    var
        LibraryLabelPrintJob_GC: Codeunit "Library - Label Print Job";
        IsInitialized_G: Boolean;

    [Test]
    procedure CreateLabelPrintJob()
    var
        LabelPrintJobHeader_LT: Record "Label Print Job Header";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
    begin
        // beterna THK 23.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create Label Print Job with fashion items

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [WHEN] Create Label Print Job
        LibraryLabelPrintJob_GC.CreateLabelPrintJob(LabelPrintJobHeader_LT);

        // [THEN] Verify Label Print Job
        LabelPrintJobHeader_LT.TestField("Label Type");
        // LabelPrintJobHeader_LT.TestField("Printer Name");

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
        LabelPrintJobLine_LT.FindSet(true, false);
        repeat
            LabelPrintJobLine_LT.TestField("Item No.");
            LabelPrintJobLine_LT.TestField("Variant Code");
            LabelPrintJobLine_LT.TestField(Colour);
            LabelPrintJobLine_LT.TestField("Size Run");
            LabelPrintJobLine_LT.TestField(Size);
            LabelPrintJobLine_LT.TestField("Print Size");
            LabelPrintJobLine_LT.TestField(Quantity);
        until LabelPrintJobLine_LT.Next() = 0;
    end;

    [Test]
    procedure LabelPrintJobDeletion()
    var
        LabelPrintJobHeader_LT: Record "Label Print Job Header";
        LabelPrintJobHeader2_LT: Record "Label Print Job Header";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
        LabelPrintJobTrackingLine_LT: Record "Label Print Job Tracking Line";
        DelIncompleteErr: Label 'Deletion incomplete';
    begin
        // beterna THK 23.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create and Delete Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob_GC.CreateLabelPrintJob(LabelPrintJobHeader_LT);

        // [WHEN] Delete Label Print Job
        LabelPrintJobHeader2_LT := LabelPrintJobHeader_LT;
        LabelPrintJobHeader_LT.Delete(true);

        // [THEN] Check that Label Print Job is deleted
        if LabelPrintJobHeader_LT.Get(LabelPrintJobHeader_LT."No.") then
            Error(DelIncompleteErr);

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader2_LT."No.");
        if not LabelPrintJobLine_LT.IsEmpty then
            Error(DelIncompleteErr);

        LabelPrintJobTrackingLine_LT.Reset();
        LabelPrintJobTrackingLine_LT.SetRange("Document No.", LabelPrintJobHeader2_LT."No.");
        if not LabelPrintJobTrackingLine_LT.IsEmpty then
            Error(DelIncompleteErr);
    end;

    [Test]
    procedure CreateAndReleaseLabelPrintJob()
    var
        LabelPrintJobHeader_LT: Record "Label Print Job Header";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create and Release Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob_GC.CreateLabelPrintJob(LabelPrintJobHeader_LT);

        // [WHEN] Release Label Print Job
        LibraryLabelPrintJob_GC.ReleaseLabelPrintJob(LabelPrintJobHeader_LT);

        // [THEN] Check that Label Print Job is released
        LabelPrintJobHeader_LT.TestField(Status, LabelPrintJobHeader_LT.Status::Released);

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
        LabelPrintJobLine_LT.SetFilter(Status, '<>%1', LabelPrintJobLine_LT.Status::Released);
        if LabelPrintJobLine_LT.FindFirst() then
            LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Released);
    end;

    [Test]
    procedure ReOpenLabelPrintJob()
    var
        LabelPrintJobHeader_LT: Record "Label Print Job Header";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create,Release and Reopen Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob_GC.CreateLabelPrintJob(LabelPrintJobHeader_LT);

        // [GIVEN] Release Label Print Job
        LibraryLabelPrintJob_GC.ReleaseLabelPrintJob(LabelPrintJobHeader_LT);

        // [WHEN] ReOpen Label Print Job
        LibraryLabelPrintJob_GC.ReOpenLabelPrintJob(LabelPrintJobHeader_LT);

        // [THEN] Check that Label Print Job is reopened
        LabelPrintJobHeader_LT.TestField(Status, LabelPrintJobHeader_LT.Status::Open);

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
        LabelPrintJobLine_LT.SetFilter(Status, '<>%1', LabelPrintJobLine_LT.Status::Open);
        if LabelPrintJobLine_LT.FindFirst() then
            LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Open);
    end;

    [HandlerFunctions('ItemLabelReportHandler,ItemLabelRequestPageHandler')]
    [Test]
    procedure PrintLabelPrintJob()
    var
        LabelPrintJobHeader_LT: Record "Label Print Job Header";
        LabelPrintJobLine_LT: Record "Label Print Job Line";
    begin
        // beterna THK 24.04.2020
        // [FEATURE] [LPJ]
        // [SCENARIO] Create,Release and Print Label Print Job

        // [GIVEN] Setup FN demonstration data
        Initialize();

        // [GIVEN] Create Label Print Job
        LibraryLabelPrintJob_GC.CreateLabelPrintJob(LabelPrintJobHeader_LT);

        // [GIVEN] Release Label Print Job
        LibraryLabelPrintJob_GC.ReleaseLabelPrintJob(LabelPrintJobHeader_LT);

        // [WHEN] Print Label Print Job
        Commit();
        LibraryLabelPrintJob_GC.PrintLabelPrintJob(LabelPrintJobHeader_LT);

        // [THEN] Check that Label Print Job is printed
        LabelPrintJobHeader_LT.TestField(Status, LabelPrintJobHeader_LT.Status::Printed);

        LabelPrintJobLine_LT.Reset();
        LabelPrintJobLine_LT.SetRange("Document No.", LabelPrintJobHeader_LT."No.");
        LabelPrintJobLine_LT.SetFilter(Status, '<>%1', LabelPrintJobLine_LT.Status::Printed);
        if LabelPrintJobLine_LT.FindFirst() then
            LabelPrintJobLine_LT.TestField(Status, LabelPrintJobLine_LT.Status::Printed);
    end;

    [ReportHandler]
    procedure ItemLabelReportHandler(var ItemLabel: Report "Item Label")
    begin
        ;
        //ItemLabel_PR.
    end;

    [RequestPageHandler]
    procedure ItemLabelRequestPageHandler(var ItemLabel: TestRequestPage "Item Label")
    begin
        ;
    end;

    procedure Initialize()
    var
        InitializeBeFashion_LC: Codeunit "Initialize Be-Fashion";
        CreateFNTestData_LC: Codeunit "Create Fashion Demo Data";
    begin
        if IsInitialized_G then
            exit;

        // Create FN Demo Data
        CreateFNTestData_LC.Run();

        // FN Standardeinrichtung aktivieren
        InitializeBeFashion_LC.EnableDefaultFNChecks();

        IsInitialized_G := true;
    end;
}

