namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;
using System.Utilities;

codeunit 5594897 "No Series Admin Processing"
{
    Access = Internal;
    Permissions =
        tabledata "No. Series" = RI,
        tabledata "No. Series Administration" = RIMD,
        tabledata "No. Series Line" = RID;

    internal procedure CreateNoSeriesAndUpdateSetups(AskQuestion: Boolean; DeleteExistingNoSerieLines: Boolean)
    var
        NoSeriesAdministration: Record "No. Series Administration";
        CreateNoSeriesDeleteOldLinesQst: Label 'Create No. Series and Update Setup Tables!\If No. Series Code exist new No. Serie lines would be deleted and created new.\Continue?';
    begin
        if AskQuestion then
            if not ConfirmManagement.GetResponse(CreateNoSeriesDeleteOldLinesQst, false) then
                exit;

        this.SetProcessFilters(NoSeriesAdministration);
        NoSeriesAdminEventBridge.OnCreateNoSeriesAndUpdateSetups_OnBeforeFindSet(NoSeriesAdministration);
        if NoSeriesAdministration.FindSet(true) then
            repeat
                this.ProcessNoSeriesAdministration(NoSeriesAdministration, DeleteExistingNoSerieLines);
            until NoSeriesAdministration.Next() = 0;
    end;

    local procedure ProcessNoSeriesAdministration(NoSeriesAdministration: Record "No. Series Administration"; DeleteExistingNoSerieLines: Boolean)
    var
        NoSeries: Record "No. Series";
        NoSeriesLine: Record "No. Series Line";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        NextLineNo: Integer;
    begin
        if this.ShouldSkipNoSeriesAdministration(NoSeriesAdministration) then
            exit;

        this.EnsureSetupIsFound(NoSeriesAdministration."Table No.", NoSeriesAdministration."Company Name", RecordRef);
        FieldRef := RecordRef.Field(NoSeriesAdministration."Field No.");

        NoSeries.ChangeCompany(NoSeriesAdministration."Company Name");
        NoSeriesLine.ChangeCompany(NoSeriesAdministration."Company Name");

        this.EnsureNoSeries(NoSeriesAdministration, NoSeries);
        this.DeleteNoSeriesLinesIfRequested(DeleteExistingNoSerieLines, NoSeriesLine, NoSeries.Code);

        NextLineNo := this.GetNextNoSeriesLineNo(NoSeriesLine, NoSeries.Code);
        this.CreateInitialNoSeriesLineIfRequired(NoSeriesAdministration, NoSeriesLine, NoSeries.Code, NextLineNo);
        this.CreateNoSeriesLine(NoSeriesAdministration, NoSeriesLine, NoSeries.Code, NextLineNo, NoSeriesAdministration."Starting Date", true);

        this.SetNoSeriesAdministrationProcessed(NoSeriesAdministration);

        FieldRef.Value := NoSeries.Code;
        RecordRef.Modify();
        RecordRef.Close();
    end;

    local procedure SetProcessFilters(var NoSeriesAdministration: Record "No. Series Administration")
    begin
        NoSeriesAdministration.Reset();
        NoSeriesAdministration.SetCurrentKey("To Process", Processed);
        NoSeriesAdministration.SetRange("To Process", true);
        NoSeriesAdministration.SetRange("Processed", false);
        NoSeriesAdministration.SetFilter("No. Series Code", '<>%1', '');
        NoSeriesAdministration.SetFilter("Starting No.", '<>%1', '');
    end;

    local procedure ShouldSkipNoSeriesAdministration(NoSeriesAdministration: Record "No. Series Administration"): Boolean
    begin
        exit(NoSeriesAdminMetadataMgt.CheckIfTableIsUnknown(NoSeriesAdministration."Table No.") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsUnknown(NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No.") or
             NoSeriesAdminMetadataMgt.CheckIfTableIsRemoved(NoSeriesAdministration."Table No.") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsRemoved(NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No."));
    end;

    local procedure EnsureSetupIsFound(TableNo: Integer; CompanyName: Text[50]; var RecordRef: RecordRef)
    begin
        if NoSeriesAdminMetadataMgt.CheckIfSetupIsFound(TableNo, CompanyName, RecordRef) then
            exit;

        RecordRef.Init();
        RecordRef.Insert();
    end;

    local procedure EnsureNoSeries(NoSeriesAdministration: Record "No. Series Administration"; var NoSeries: Record "No. Series")
    begin
        NoSeries.SetLoadFields(Code, Description, "Default Nos.", "Manual Nos.", "Date Order");
        if NoSeries.Get(NoSeriesAdministration."No. Series Code") then
            exit;

        NoSeries.Init();
        NoSeries.Validate(Code, NoSeriesAdministration."No. Series Code");
        NoSeries.Validate(Description, NoSeriesAdministration."No. Series Description");
        NoSeries.Validate("Default Nos.", NoSeriesAdministration."Default Nos.");
        NoSeries.Validate("Manual Nos.", NoSeriesAdministration."Manual Nos.");
        NoSeries.Validate("Date Order", NoSeriesAdministration."Date Order");

        NoSeriesAdminEventBridge.OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeries(NoSeriesAdministration, NoSeries);
        NoSeries.Insert(true);
    end;

    local procedure DeleteNoSeriesLinesIfRequested(DeleteExistingNoSerieLines: Boolean; var NoSeriesLine: Record "No. Series Line"; NoSeriesCode: Code[20])
    begin
        if not DeleteExistingNoSerieLines then
            exit;

        NoSeriesLine.Reset();
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        if not NoSeriesLine.IsEmpty() then
            NoSeriesLine.DeleteAll(true);
    end;

    local procedure GetNextNoSeriesLineNo(var NoSeriesLine: Record "No. Series Line"; NoSeriesCode: Code[20]): Integer
    begin
        NoSeriesLine.Reset();
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        NoSeriesLine.SetLoadFields("Line No.");
        NoSeriesLine.ReadIsolation := NoSeriesLine.ReadIsolation::UpdLock;
        if NoSeriesLine.FindLast() then
            exit(NoSeriesLine."Line No." + 10000);

        exit(10000);
    end;

    local procedure CreateInitialNoSeriesLineIfRequired(NoSeriesAdministration: Record "No. Series Administration"; var NoSeriesLine: Record "No. Series Line"; NoSeriesCode: Code[20]; var NextLineNo: Integer)
    begin
        if NextLineNo <> 10000 then
            exit;

        // Create empty line in case of locking issues, when No. Series lines gets in further processes
        this.CreateNoSeriesLine(NoSeriesAdministration, NoSeriesLine, NoSeriesCode, NextLineNo, CalcDate('<-1Y-CY>', NoSeriesAdministration."Starting Date"), false);
        NextLineNo += 10000;
    end;

    local procedure CreateNoSeriesLine(NoSeriesAdministration: Record "No. Series Administration"; var NoSeriesLine: Record "No. Series Line"; NoSeriesCode: Code[20]; LineNo: Integer; StartingDate: Date; CopyUsageState: Boolean)
    begin
        NoSeriesLine.Init();
        NoSeriesLine.Validate("Series Code", NoSeriesCode);
        NoSeriesLine.Validate("Line No.", LineNo);
        NoSeriesLine.Validate("Starting Date", StartingDate);
        NoSeriesLine.Validate("Starting No.", NoSeriesAdministration."Starting No.");
        NoSeriesLine.Validate("Ending No.", NoSeriesAdministration."Ending No.");
        NoSeriesLine.Validate("Warning No.", NoSeriesAdministration."Warning No.");
        NoSeriesLine.Validate("Increment-by No.", NoSeriesAdministration."Increment-by No.");
        if CopyUsageState then begin
            if NoSeriesAdministration."Last No. Used" <> '' then begin
                NoSeriesLine.Validate("Last No. Used", NoSeriesAdministration."Last No. Used");
                NoSeriesLine.Validate("Last Date Used", NoSeriesAdministration."Last Date Used");
            end;
            NoSeriesLine.Validate(Implementation, NoSeriesAdministration.Implementation);
        end;
        NoSeriesAdminEventBridge.OnCreateNoSeriesAndUpdateSetups_OnBeforeInsertNoSeriesLine(NoSeriesAdministration, NoSeriesLine);
        NoSeriesLine.Insert(true);
    end;

    local procedure SetNoSeriesAdministrationProcessed(NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesAdministrationProcessed: Record "No. Series Administration";
        NoSeriesAdminErrorHelper: Codeunit "No Series Admin Error Helper";
    begin
        if not NoSeriesAdministrationProcessed.Get(NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No.") then
            NoSeriesAdminErrorHelper.ThrowRecordNotFound(NoSeriesAdministrationProcessed.TableCaption(), StrSubstNo(NoSeriesAdministrationKeyTxt, NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No."));

        NoSeriesAdministrationProcessed.Validate("To Process", false);
        NoSeriesAdministrationProcessed.Validate("Processed", true);
        NoSeriesAdminEventBridge.OnCreateNoSeriesAndUpdateSetups_OnBeforeModify(NoSeriesAdministrationProcessed);
        NoSeriesAdministrationProcessed.Modify(true);
    end;

    var
        ConfirmManagement: Codeunit "Confirm Management";
        NoSeriesAdminEventBridge: Codeunit "No Series Admin Event Bridge";
        NoSeriesAdminMetadataMgt: Codeunit "No Series Admin Metadata Mgt";
        NoSeriesAdministrationKeyTxt: Label 'Company Name=%1, Table No.=%2, Field No.=%3', Comment = '%1 is the company name, %2 is the table number, and %3 is the field number.';
}