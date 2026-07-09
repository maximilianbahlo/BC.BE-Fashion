namespace BeTerna.Fashion.NoSeriesManagement.Test;

using BeTerna.Fashion.NoSeriesManagement;
using Microsoft.Foundation.NoSeries;
using Microsoft.Sales.Setup;

codeunit 50000 "NoSeriesAdminFactory"
{
    Access = Internal;

    internal procedure CreateSalesOrderNosAdministration(var NoSeriesAdministration: Record "No. Series Administration"; NoSeriesCode: Code[20])
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        EnsureSalesReceivablesSetupExists();
        DeleteSalesOrderNosAdministration();
        DeleteNoSeriesWithLines(NoSeriesCode);

        NoSeriesAdministration.Init();
        NoSeriesAdministration.Validate("Company Name", CopyStr(CompanyName(), 1, MaxStrLen(NoSeriesAdministration."Company Name")));
        NoSeriesAdministration.Validate("Table No.", Database::"Sales & Receivables Setup");
        NoSeriesAdministration.Validate("Field No.", SalesReceivablesSetup.FieldNo("Order Nos."));
        NoSeriesAdministration.Validate("No. Series Code", NoSeriesCode);
        NoSeriesAdministration.Validate("No. Series Description", CopyStr(NoSeriesCode + ' test series', 1, MaxStrLen(NoSeriesAdministration."No. Series Description")));
        NoSeriesAdministration.Validate("Default Nos.", true);
        NoSeriesAdministration.Validate("Manual Nos.", false);
        NoSeriesAdministration.Validate("Starting Date", WorkDate());
        NoSeriesAdministration.Validate("Starting No.", 'TST0001');
        NoSeriesAdministration.Validate("Ending No.", 'TST9999');
        NoSeriesAdministration.Validate("Warning No.", 'TST9950');
        NoSeriesAdministration.Validate("Increment-by No.", 1);
        NoSeriesAdministration.Validate("To Process", true);
        NoSeriesAdministration.Insert(true);
    end;

    internal procedure CreateSalesOrderNosAdministrationWithExistingLine(var NoSeriesAdministration: Record "No. Series Administration"; NoSeriesCode: Code[20])
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
    begin
        CreateSalesOrderNosAdministration(NoSeriesAdministration, NoSeriesCode);

        NoSeries.Init();
        NoSeries.Validate(Code, NoSeriesCode);
        NoSeries.Validate(Description, 'Existing test series');
        NoSeries.Insert(true);

        NoSeriesLine.Init();
        NoSeriesLine.Validate("Series Code", NoSeriesCode);
        NoSeriesLine.Validate("Line No.", 10000);
        NoSeriesLine.Validate("Starting Date", CalcDate('<-2Y-CY>', WorkDate()));
        NoSeriesLine.Validate("Starting No.", 'OLD0001');
        NoSeriesLine.Validate("Ending No.", 'OLD9999');
        NoSeriesLine.Validate("Warning No.", 'OLD9950');
        NoSeriesLine.Validate("Increment-by No.", 1);
        NoSeriesLine.Insert(true);
    end;

    internal procedure DeleteSalesOrderNosAdministration()
    var
        NoSeriesAdministration: Record "No. Series Administration";
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if NoSeriesAdministration.Get(CopyStr(CompanyName(), 1, MaxStrLen(NoSeriesAdministration."Company Name")), Database::"Sales & Receivables Setup", SalesReceivablesSetup.FieldNo("Order Nos.")) then
            NoSeriesAdministration.Delete(true);
    end;

    internal procedure DeleteNoSeriesWithLines(NoSeriesCode: Code[20])
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
    begin
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        if not NoSeriesLine.IsEmpty() then
            NoSeriesLine.DeleteAll(true);

        if NoSeries.Get(NoSeriesCode) then
            NoSeries.Delete(true);
    end;

    internal procedure EnsureSalesReceivablesSetupExists()
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        if SalesReceivablesSetup.Get() then
            exit;

        SalesReceivablesSetup.Init();
        SalesReceivablesSetup.Insert(true);
    end;
}
