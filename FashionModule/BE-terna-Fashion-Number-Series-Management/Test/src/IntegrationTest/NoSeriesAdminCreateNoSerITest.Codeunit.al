namespace BeTerna.Fashion.NoSeriesManagement.Test;

using BeTerna.Fashion.NoSeriesManagement;
using Microsoft.Sales.Setup;
using System.TestLibraries.Utilities;

codeunit 50003 "NoSeriesAdminCreateNoSerITest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = IntegrationTest;

    var
        Assert: Codeunit "Library Assert";
        NoSeriesAdminAssert: Codeunit "NoSeriesAdminAssert";
        NoSeriesAdminFactory: Codeunit "NoSeriesAdminFactory";
        NoSeriesAdminManagement: Codeunit "No Series Admin Management";

    [Test]
    procedure CreateNoSeriesAndUpdateSetupsCreatesSeriesLinesAndMarksProcessed()
    var
        NoSeriesAdministration: Record "No. Series Administration";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        NoSeriesCode: Code[20];
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Create no. series, no. series lines and update setup from a processable administration line.

        // [GIVEN] A processable administration line for Sales & Receivables Setup Order Nos.
        NoSeriesCode := 'NSA-IT-001';
        NoSeriesAdminFactory.CreateSalesOrderNosAdministration(NoSeriesAdministration, NoSeriesCode);

        // [WHEN] No. series and setup fields are created and updated.
        NoSeriesAdminManagement.CreateNoSeriesAndUpdateSetups(false, false);

        // [THEN] The no. series header exists.
        NoSeriesAdminAssert.AssertNoSeriesCreated(NoSeriesCode, NoSeriesAdministration."No. Series Description");

        // [THEN] The previous-period dummy line and current line exist.
        NoSeriesAdminAssert.AssertNoSeriesLineCount(NoSeriesCode, 2);
        NoSeriesAdminAssert.AssertNoSeriesLine(NoSeriesCode, CalcDate('<-1Y-CY>', NoSeriesAdministration."Starting Date"), NoSeriesAdministration."Starting No.", NoSeriesAdministration."Ending No.", NoSeriesAdministration."Warning No.");
        NoSeriesAdminAssert.AssertNoSeriesLine(NoSeriesCode, NoSeriesAdministration."Starting Date", NoSeriesAdministration."Starting No.", NoSeriesAdministration."Ending No.", NoSeriesAdministration."Warning No.");

        // [THEN] The setup field references the created no. series.
        Assert.IsTrue(SalesReceivablesSetup.Get(), 'Expected sales receivables setup to exist.');
        Assert.AreEqual(NoSeriesCode, SalesReceivablesSetup."Order Nos.", SalesReceivablesSetup.FieldCaption("Order Nos."));

        // [THEN] The administration line is marked as processed.
        NoSeriesAdminAssert.AssertAdministrationProcessed(NoSeriesAdministration);
    end;

    [Test]
    procedure CreateNoSeriesAndUpdateSetupsDeletesExistingLinesWhenRequested()
    var
        NoSeriesAdministration: Record "No. Series Administration";
        NoSeriesCode: Code[20];
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Existing no. series lines are deleted before recreation when requested.

        // [GIVEN] A processable administration line and an existing no. series line.
        NoSeriesCode := 'NSA-IT-002';
        NoSeriesAdminFactory.CreateSalesOrderNosAdministrationWithExistingLine(NoSeriesAdministration, NoSeriesCode);

        // [WHEN] No. series and setup fields are created with deletion of existing lines.
        NoSeriesAdminManagement.CreateNoSeriesAndUpdateSetups(false, true);

        // [THEN] Only the recreated dummy line and current line remain.
        NoSeriesAdminAssert.AssertNoSeriesLineCount(NoSeriesCode, 2);
        NoSeriesAdminAssert.AssertNoSeriesLine(NoSeriesCode, NoSeriesAdministration."Starting Date", NoSeriesAdministration."Starting No.", NoSeriesAdministration."Ending No.", NoSeriesAdministration."Warning No.");
        NoSeriesAdminAssert.AssertAdministrationProcessed(NoSeriesAdministration);
    end;
}
