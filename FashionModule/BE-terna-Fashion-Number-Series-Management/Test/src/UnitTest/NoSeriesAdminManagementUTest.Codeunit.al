namespace BeTerna.Fashion.NoSeriesManagement.Test;

using BeTerna.Fashion.NoSeriesManagement;
using System.TestLibraries.Utilities;
using Microsoft.Foundation.NoSeries;

codeunit 50002 "NoSeriesAdminManagementUTest"
{
    Access = Internal;
    Subtype = Test;
    TestPermissions = Disabled;
    TestType = UnitTest;

    var
        Assert: Codeunit "Library Assert";
        NoSeriesAdminAssert: Codeunit "NoSeriesAdminAssert";
        NoSeriesAdminManagement: Codeunit "No Series Admin Management";

    [Test]
    procedure SetNoSeriesNosCalculatesAllPrefixSequences()
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Calculate starting, ending and warning numbers for every prefix sequence.

        // [GIVEN] No. series administration values with prefix, company and year signs.
        // [WHEN] SetNoSeriesNos is executed for each prefix sequence.
        // [THEN] The generated numbers use the configured prefix order.
        VerifyNoSeriesNos("No. Series Prefix Sequence"::" ", '0001', '9999', '9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Prefix + Company + Year", 'PCY0001', 'PCY9999', 'PCY9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Prefix + Year + Company", 'PYC0001', 'PYC9999', 'PYC9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Company + Prefix + Year", 'CPY0001', 'CPY9999', 'CPY9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Company + Year + Prefix", 'CYP0001', 'CYP9999', 'CYP9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Year + Prefix + Company", 'YPC0001', 'YPC9999', 'YPC9950');
        VerifyNoSeriesNos("No. Series Prefix Sequence"::"Year + Company + Prefix", 'YCP0001', 'YCP9999', 'YCP9950');
    end;

    [Test]
    procedure SetNoSeriesNosLeavesNumbersUnchangedForZeroLength()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Zero no. length exits without recalculating numbers.

        // [GIVEN] Existing numbers and no. series no. length 0.
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("No. Series No. Length", 0);
        NoSeriesAdministration.Validate("Starting No.", 'OLDSTART');
        NoSeriesAdministration.Validate("Ending No.", 'OLDEND');
        NoSeriesAdministration.Validate("Warning No.", 'OLDWARN');

        // [WHEN] SetNoSeriesNos is executed.
        NoSeriesAdminManagement.SetNoSeriesNos(NoSeriesAdministration);

        // [THEN] The numbers stay unchanged.
        NoSeriesAdminAssert.AssertNoSeriesAdministrationNos(NoSeriesAdministration, 'OLDSTART', 'OLDEND', 'OLDWARN');
    end;

    [Test]
    procedure SetNoSeriesNosClampsLengthToAvailableFieldLength()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Number length is clamped when prefix and numeric part exceed field length.

        // [GIVEN] A long prefix and an oversized numeric length.
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("No. Series Prefix Sequence", "No. Series Prefix Sequence"::"Prefix + Company + Year");
        NoSeriesAdministration.Validate("No. Series Prefix", 'PRE');
        NoSeriesAdministration.Validate("No. Series Company Sign", 'COMP');
        NoSeriesAdministration.Validate("No. Series Year Sign", '2026');
        NoSeriesAdministration.Validate("No. Series No. Length", 20);

        // [WHEN] SetNoSeriesNos is executed.
        NoSeriesAdminManagement.SetNoSeriesNos(NoSeriesAdministration);

        // [THEN] The length is reduced to fit the Code[20] number fields.
        Assert.AreEqual(9, NoSeriesAdministration."No. Series No. Length", NoSeriesAdministration.FieldCaption("No. Series No. Length"));
        NoSeriesAdminAssert.AssertNoSeriesAdministrationNos(NoSeriesAdministration, 'PRECOMP2026000000001', 'PRECOMP2026999999999', 'PRECOMP2026999999950');
    end;

    [Test]
    procedure SetNoSeriesNosUsesEndingNoAsWarningNoForSingleDigitLength()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Single digit no. length uses ending no. as warning no.

        // [GIVEN] No. length 1.
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("No. Series No. Length", 1);

        // [WHEN] SetNoSeriesNos is executed.
        NoSeriesAdminManagement.SetNoSeriesNos(NoSeriesAdministration);

        // [THEN] Warning no. equals ending no.
        NoSeriesAdminAssert.AssertNoSeriesAdministrationNos(NoSeriesAdministration, '1', '9', '9');
    end;

    [Test]
    procedure StartingDateClearsLastUsageValues()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Changing starting date clears last used values.

        // [GIVEN] Last used values are present.
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("Starting Date", WorkDate());
        NoSeriesAdministration.Validate("Last Date Used", WorkDate());
        NoSeriesAdministration.Validate("Last No. Used", 'USED001');

        // [WHEN] Starting date changes.
        NoSeriesAdministration.Validate("Starting Date", WorkDate() + 1);

        // [THEN] Last used values are cleared.
        Assert.AreEqual(0D, NoSeriesAdministration."Last Date Used", NoSeriesAdministration.FieldCaption("Last Date Used"));
        Assert.AreEqual('', NoSeriesAdministration."Last No. Used", NoSeriesAdministration.FieldCaption("Last No. Used"));
    end;

    [Test]
    procedure LastDateUsedBeforeStartingDateErrors()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Last date used cannot be earlier than starting date.

        // [GIVEN] Starting date is set.
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("Starting Date", WorkDate());

        // [WHEN] Last date used is earlier than starting date.
        asserterror NoSeriesAdministration.Validate("Last Date Used", WorkDate() - 1);

        // [THEN] Validation raises an error.
        Assert.AreNotEqual('', GetLastErrorText(), 'Expected validation error.');
    end;

    [Test]
    procedure ProcessedPopulatesAndClearsProcessingMetadata()
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        // [FEATURE] [no-series-admin]
        // [SCENARIO] Processed validation maintains processing metadata.

        // [GIVEN] An unprocessed administration record.
        InitializeNoSeriesAdministration(NoSeriesAdministration);

        // [WHEN] Processed is set to true.
        NoSeriesAdministration.Validate(Processed, true);

        // [THEN] Processing metadata is populated.
        Assert.AreEqual(CopyStr(UserId(), 1, MaxStrLen(NoSeriesAdministration."Processed (User)")), NoSeriesAdministration."Processed (User)", NoSeriesAdministration.FieldCaption("Processed (User)"));
        Assert.AreEqual(Today(), NoSeriesAdministration."Processed (Date)", NoSeriesAdministration.FieldCaption("Processed (Date)"));
        Assert.AreNotEqual(0T, NoSeriesAdministration."Processed (Time)", NoSeriesAdministration.FieldCaption("Processed (Time)"));

        // [WHEN] Processed is reset to false.
        NoSeriesAdministration.Validate(Processed, false);

        // [THEN] Processing metadata is cleared.
        Assert.AreEqual('', NoSeriesAdministration."Processed (User)", NoSeriesAdministration.FieldCaption("Processed (User)"));
        Assert.AreEqual(0D, NoSeriesAdministration."Processed (Date)", NoSeriesAdministration.FieldCaption("Processed (Date)"));
        Assert.AreEqual(0T, NoSeriesAdministration."Processed (Time)", NoSeriesAdministration.FieldCaption("Processed (Time)"));
    end;

    local procedure VerifyNoSeriesNos(PrefixSequence: Enum "No. Series Prefix Sequence"; ExpectedStartingNo: Code[20]; ExpectedEndingNo: Code[20]; ExpectedWarningNo: Code[20])
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        InitializeNoSeriesAdministration(NoSeriesAdministration);
        NoSeriesAdministration.Validate("No. Series Prefix Sequence", PrefixSequence);
        NoSeriesAdministration.Validate("No. Series Prefix", 'P');
        NoSeriesAdministration.Validate("No. Series Company Sign", 'C');
        NoSeriesAdministration.Validate("No. Series Year Sign", 'Y');
        NoSeriesAdministration.Validate("No. Series No. Length", 4);

        NoSeriesAdminManagement.SetNoSeriesNos(NoSeriesAdministration);

        NoSeriesAdminAssert.AssertNoSeriesAdministrationNos(NoSeriesAdministration, ExpectedStartingNo, ExpectedEndingNo, ExpectedWarningNo);
    end;

    local procedure InitializeNoSeriesAdministration(var NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeries: Record "No. Series";
    begin
        NoSeriesAdministration.Init();
        NoSeriesAdministration.Validate("Company Name", CopyStr(CompanyName(), 1, MaxStrLen(NoSeriesAdministration."Company Name")));
        NoSeriesAdministration.Validate("Table No.", Database::"No. Series");
        NoSeriesAdministration.Validate("Field No.", NoSeries.FieldNo(Code));
    end;
}
