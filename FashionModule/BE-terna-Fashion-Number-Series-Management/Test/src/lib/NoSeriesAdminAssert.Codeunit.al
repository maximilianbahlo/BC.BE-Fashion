namespace BeTerna.Fashion.NoSeriesManagement.Test;

using BeTerna.Fashion.NoSeriesManagement;
using Microsoft.Foundation.NoSeries;
using System.TestLibraries.Utilities;

codeunit 50001 "NoSeriesAdminAssert"
{
    Access = Internal;

    var
        Assert: Codeunit "Library Assert";

    internal procedure AssertNoSeriesAdministrationNos(NoSeriesAdministration: Record "No. Series Administration"; ExpectedStartingNo: Code[20]; ExpectedEndingNo: Code[20]; ExpectedWarningNo: Code[20])
    begin
        Assert.AreEqual(ExpectedStartingNo, NoSeriesAdministration."Starting No.", NoSeriesAdministration.FieldCaption("Starting No."));
        Assert.AreEqual(ExpectedEndingNo, NoSeriesAdministration."Ending No.", NoSeriesAdministration.FieldCaption("Ending No."));
        Assert.AreEqual(ExpectedWarningNo, NoSeriesAdministration."Warning No.", NoSeriesAdministration.FieldCaption("Warning No."));
    end;

    internal procedure AssertAdministrationProcessed(NoSeriesAdministration: Record "No. Series Administration")
    begin
        Assert.IsTrue(NoSeriesAdministration.Get(NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No."), 'Expected no. series administration line to exist.');
        Assert.AreEqual(false, NoSeriesAdministration."To Process", NoSeriesAdministration.FieldCaption("To Process"));
        Assert.AreEqual(true, NoSeriesAdministration.Processed, NoSeriesAdministration.FieldCaption(Processed));
        Assert.AreEqual(CopyStr(UserId(), 1, MaxStrLen(NoSeriesAdministration."Processed (User)")), NoSeriesAdministration."Processed (User)", NoSeriesAdministration.FieldCaption("Processed (User)"));
        Assert.AreEqual(Today(), NoSeriesAdministration."Processed (Date)", NoSeriesAdministration.FieldCaption("Processed (Date)"));
    end;

    internal procedure AssertNoSeriesCreated(NoSeriesCode: Code[20]; ExpectedDescription: Text[100])
    var
        NoSeries: Record "No. Series";
    begin
        NoSeries.SetLoadFields(Description);
        Assert.IsTrue(NoSeries.Get(NoSeriesCode), 'Expected no. series to exist.');
        Assert.AreEqual(ExpectedDescription, NoSeries.Description, NoSeries.FieldCaption(Description));
    end;

    internal procedure AssertNoSeriesLine(NoSeriesCode: Code[20]; StartingDate: Date; StartingNo: Code[20]; EndingNo: Code[20]; WarningNo: Code[20])
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        NoSeriesLine.SetRange("Starting Date", StartingDate);
        NoSeriesLine.SetLoadFields("Starting No.", "Ending No.", "Warning No.");
        Assert.IsTrue(NoSeriesLine.FindFirst(), 'Expected no. series line to exist.');

        Assert.AreEqual(StartingNo, NoSeriesLine."Starting No.", NoSeriesLine.FieldCaption("Starting No."));
        Assert.AreEqual(EndingNo, NoSeriesLine."Ending No.", NoSeriesLine.FieldCaption("Ending No."));
        Assert.AreEqual(WarningNo, NoSeriesLine."Warning No.", NoSeriesLine.FieldCaption("Warning No."));
    end;

    internal procedure AssertNoSeriesLineCount(NoSeriesCode: Code[20]; ExpectedCount: Integer)
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        Assert.AreEqual(ExpectedCount, NoSeriesLine.Count(), 'Unexpected no. series line count.');
    end;
}
