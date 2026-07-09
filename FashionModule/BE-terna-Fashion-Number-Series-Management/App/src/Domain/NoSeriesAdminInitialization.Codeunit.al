namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Foundation.NoSeries;
using Microsoft.Utilities;
using System.Environment;
using System.Reflection;
using System.Utilities;

codeunit 5594896 "No Series Admin Initialization"
{
    Access = Internal;
    Permissions =
        tabledata Company = R,
        tabledata "No. Series" = R,
        tabledata "No. Series Admin. Black List" = RIMD,
        tabledata "No. Series Administration" = RIMD,
        tabledata "No. Series Line" = R,
        tabledata "Table Relations Metadata" = R;

    internal procedure NewInitializationNoSeriesAdministrationLines(AskQuestion: Boolean; DeleteExisting: Boolean)
    var
        Company: Record Company;
        CountCompanies: Integer;
    begin
        if not this.ConfirmInitialization(AskQuestion, DeleteExisting) then
            exit;

        if not this.SelectCompanies(Company, CountCompanies) then
            exit;

        this.DeleteExistingAdministrationLines(DeleteExisting);

        repeat
            this.ProcessCompanyAdministrationMetadata(Company);
        until Company.Next() = 0;
    end;

    internal procedure NewInitializationNoSeriesAdministrationBlackList(AskQuestion: Boolean)
    var
        Company: Record Company;
        CountCompanies: Integer;
        InitalizeAllQst: Label 'Initialize all? Existing records will be deleted.';
    begin
        if AskQuestion then
            if not ConfirmManagement.GetResponse(InitalizeAllQst, false) then
                exit;

        if not this.SelectCompanies(Company, CountCompanies) then
            exit;

        this.ClearNoSeriesAdminBlackList();

        repeat
            this.ProcessCompanyBlackListMetadata(Company);
        until Company.Next() = 0;
    end;

    internal procedure InitializationNoSeriesAdministrationLinesWithExistingData(AskQuestion: Boolean)
    var
        Company: Record Company;
        CountCompanies: Integer;
        InitalizeWithExistingDataQst: Label 'Initialize fields for records? Existing default settings will be overwritten.';
    begin
        if AskQuestion then
            if not ConfirmManagement.GetResponse(InitalizeWithExistingDataQst, false) then
                exit;

        if not this.SelectCompanies(Company, CountCompanies) then
            exit;

        repeat
            this.ProcessExistingDataForCompany(Company);
        until Company.Next() = 0;
    end;

    local procedure ConfirmInitialization(AskQuestion: Boolean; DeleteExisting: Boolean): Boolean
    var
        InitalizeDeleteExistingQst: Label 'Initialize all? Existing records will be deleted.';
        InitalizeOnlyNewQst: Label 'Initialize only new? Existing records only will be deleted, if they are on black list.';
    begin
        if not AskQuestion then
            exit(true);

        if DeleteExisting then
            exit(ConfirmManagement.GetResponse(InitalizeDeleteExistingQst, false));

        exit(ConfirmManagement.GetResponse(InitalizeOnlyNewQst, false));
    end;

    local procedure SelectCompanies(var Company: Record Company; var CountCompanies: Integer): Boolean
    var
        CompanyView: Page "Company View";
    begin
        CompanyView.LookupMode(true);
        if CompanyView.RunModal() <> Action::LookupOK then
            exit(false);

        CompanyView.SetSelection(Company);
        CountCompanies := Company.Count();
        exit(Company.Find('-'));
    end;

    local procedure DeleteExistingAdministrationLines(DeleteExisting: Boolean)
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        if not DeleteExisting then
            exit;

        NoSeriesAdministration.Reset();
        if not NoSeriesAdministration.IsEmpty() then
            NoSeriesAdministration.DeleteAll(true);
    end;

    local procedure ProcessCompanyAdministrationMetadata(Company: Record Company)
    var
        NoSeriesAdministration: Record "No. Series Administration";
        TableRelationsMetadata: Record "Table Relations Metadata";
        RecordRef: RecordRef;
    begin
        this.SetNoSeriesTableRelationFilters(TableRelationsMetadata);
        if TableRelationsMetadata.FindSet(false) then
            repeat
                this.HandleAdministrationMetadata(Company, TableRelationsMetadata, NoSeriesAdministration, RecordRef);
            until TableRelationsMetadata.Next() = 0;
    end;

    local procedure HandleAdministrationMetadata(Company: Record Company; TableRelationsMetadata: Record "Table Relations Metadata"; var NoSeriesAdministration: Record "No. Series Administration"; var RecordRef: RecordRef)
    begin
        if NoSeriesAdministration.Get(Company."Name", TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No.") then begin
            this.DeleteExistingAdministrationLineIfBlackListed(NoSeriesAdministration);
            exit;
        end;

        if this.ShouldCreateAdministrationLine(Company, TableRelationsMetadata, RecordRef) then
            this.CreateNoSeriesAdministrationLine(Company, TableRelationsMetadata, NoSeriesAdministration);
    end;

    local procedure DeleteExistingAdministrationLineIfBlackListed(var NoSeriesAdministration: Record "No. Series Administration")
    begin
        if NoSeriesAdminMetadataMgt.CheckIfBlacklistEntryExists(NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No.") then
            NoSeriesAdministration.Delete(true);
    end;

    local procedure ShouldCreateAdministrationLine(Company: Record Company; TableRelationsMetadata: Record "Table Relations Metadata"; var RecordRef: RecordRef): Boolean
    begin
        if NoSeriesAdminMetadataMgt.CheckIfBlacklistEntryExists(Company."Name", TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No.") then
            exit(false);

        if this.IsInvalidTableRelationMetadata(TableRelationsMetadata) then
            exit(false);

        exit(NoSeriesAdminMetadataMgt.CheckIfSetupIsFound(TableRelationsMetadata."Table ID", Company."Name", RecordRef));
    end;

    local procedure ClearNoSeriesAdminBlackList()
    var
        NoSeriesAdminBlackList: Record "No. Series Admin. Black List";
    begin
        NoSeriesAdminBlackList.Reset();
        if not NoSeriesAdminBlackList.IsEmpty() then
            NoSeriesAdminBlackList.DeleteAll(true);
    end;

    local procedure ProcessCompanyBlackListMetadata(Company: Record Company)
    var
        NoSeriesAdminBlackList: Record "No. Series Admin. Black List";
        TableRelationsMetadata: Record "Table Relations Metadata";
        RecordRef: RecordRef;
    begin
        this.SetNoSeriesTableRelationFilters(TableRelationsMetadata);
        if TableRelationsMetadata.FindSet(false) then
            repeat
                if this.ShouldCreateBlackListLine(Company, TableRelationsMetadata, RecordRef) then
                    this.CreateNoSeriesAdminBlackListLine(Company, TableRelationsMetadata, NoSeriesAdminBlackList);
            until TableRelationsMetadata.Next() = 0;
    end;

    local procedure ShouldCreateBlackListLine(Company: Record Company; TableRelationsMetadata: Record "Table Relations Metadata"; var RecordRef: RecordRef): Boolean
    begin
        if this.IsInvalidTableRelationMetadata(TableRelationsMetadata) then
            exit(false);

        exit(NoSeriesAdminMetadataMgt.CheckIfSetupIsFound(TableRelationsMetadata."Table ID", Company."Name", RecordRef));
    end;

    local procedure ProcessExistingDataForCompany(Company: Record Company)
    var
        NoSeriesAdministration: Record "No. Series Administration";
    begin
        NoSeriesAdministration.Reset();
        NoSeriesAdministration.SetRange("Company Name", Company."Name");
        if NoSeriesAdministration.FindSet(true) then
            repeat
                this.ProcessExistingAdministrationLine(NoSeriesAdministration);
            until NoSeriesAdministration.Next() = 0;
    end;

    local procedure ProcessExistingAdministrationLine(var NoSeriesAdministration: Record "No. Series Administration")
    var
        Value: Code[20];
    begin
        if not this.TryGetSetupNoSeriesValue(NoSeriesAdministration, Value) then begin
            this.ClearNoSeriesAdministrationLine(NoSeriesAdministration);
            exit;
        end;

        this.FillFieldValuesFromExistingData(NoSeriesAdministration."Company Name", Value, NoSeriesAdministration);
    end;

    local procedure TryGetSetupNoSeriesValue(NoSeriesAdministration: Record "No. Series Administration"; var Value: Code[20]): Boolean
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
    begin
        if this.IsInvalidNoSeriesAdministration(NoSeriesAdministration) then
            exit(false);

        if not NoSeriesAdminMetadataMgt.CheckIfSetupIsFound(NoSeriesAdministration."Table No.", NoSeriesAdministration."Company Name", RecordRef) then
            exit(false);

        FieldRef := RecordRef.Field(NoSeriesAdministration."Field No.");
        Value := FieldRef.Value();
        RecordRef.Close();
        exit(true);
    end;

    local procedure IsInvalidTableRelationMetadata(TableRelationsMetadata: Record "Table Relations Metadata"): Boolean
    begin
        exit(NoSeriesAdminMetadataMgt.CheckIfTableIsUnknown(TableRelationsMetadata."Table ID") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsUnknown(TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No.") or
             NoSeriesAdminMetadataMgt.CheckIfTableIsRemoved(TableRelationsMetadata."Table ID") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsRemoved(TableRelationsMetadata."Table ID", TableRelationsMetadata."Field No."));
    end;

    local procedure IsInvalidNoSeriesAdministration(NoSeriesAdministration: Record "No. Series Administration"): Boolean
    begin
        exit(NoSeriesAdminMetadataMgt.CheckIfTableIsUnknown(NoSeriesAdministration."Table No.") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsUnknown(NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No.") or
             NoSeriesAdminMetadataMgt.CheckIfTableIsRemoved(NoSeriesAdministration."Table No.") or
             NoSeriesAdminMetadataMgt.CheckIfFieldIsRemoved(NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No."));
    end;

    local procedure SetNoSeriesTableRelationFilters(var TableRelationsMetadata: Record "Table Relations Metadata")
    begin
        TableRelationsMetadata.Reset();
        TableRelationsMetadata.SetRange("Related Table ID", Database::"No. Series");
        TableRelationsMetadata.SetFilter("Table Name", '@*setup*');
        TableRelationsMetadata.SetLoadFields("Table ID", "Field No.");
    end;

    local procedure ClearNoSeriesAdministrationLine(NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesAdministrationNew: Record "No. Series Administration";
        NoSeriesAdminErrorHelper: Codeunit "No Series Admin Error Helper";
    begin
        if not NoSeriesAdministrationNew.Get(NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No.") then
            NoSeriesAdminErrorHelper.ThrowRecordNotFound(NoSeriesAdministrationNew.TableCaption(), StrSubstNo(NoSeriesAdministrationKeyTxt, NoSeriesAdministration."Company Name", NoSeriesAdministration."Table No.", NoSeriesAdministration."Field No."));
        NoSeriesAdministrationNew.Delete(true);

        NoSeriesAdministrationNew.Init();
        NoSeriesAdministrationNew.Validate("Company Name", NoSeriesAdministration."Company Name");
        NoSeriesAdministrationNew.Validate("Table No.", NoSeriesAdministration."Table No.");
        NoSeriesAdministrationNew.Validate("Field No.", NoSeriesAdministration."Field No.");
        NoSeriesAdministrationNew.Insert(true);
    end;

    local procedure CreateNoSeriesAdministrationLine(Company: Record Company;
                                                     TableRelationsMetadata: Record "Table Relations Metadata";
                                                     var NoSeriesAdministration: Record "No. Series Administration")
    begin
        NoSeriesAdministration.Init();
        NoSeriesAdministration.Validate("Company Name", Company."Name");
        NoSeriesAdministration.Validate("Table No.", TableRelationsMetadata."Table ID");
        NoSeriesAdministration.Validate("Field No.", TableRelationsMetadata."Field No.");
        NoSeriesAdminEventBridge.OnCreateNoSeriesAdministrationLine_OnBeforeInsert(TableRelationsMetadata, NoSeriesAdministration);
        NoSeriesAdministration.Insert(true);
    end;

    local procedure CreateNoSeriesAdminBlackListLine(Company: Record Company;
                                                     TableRelationsMetadata: Record "Table Relations Metadata";
                                                     var NoSeriesAdminBlackList: Record "No. Series Admin. Black List")
    begin
        NoSeriesAdminBlackList.Init();
        NoSeriesAdminBlackList.Validate("Company Name", Company."Name");
        NoSeriesAdminBlackList.Validate("Table No.", TableRelationsMetadata."Table ID");
        NoSeriesAdminBlackList.Validate("Field No.", TableRelationsMetadata."Field No.");
        NoSeriesAdminEventBridge.OnCreateNoSeriesAdminBlackListLine_OnBeforeInsert(TableRelationsMetadata, NoSeriesAdminBlackList);
        NoSeriesAdminBlackList.Insert(true);
    end;

    local procedure FillFieldValuesFromExistingData(CompanyName: Text[50]; Value: Code[20]; var NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeries: Record "No. Series";
        StartingDate: Date;
    begin
        StartingDate := CalcDate('<+CM+1D>', Today());
        NoSeriesAdminEventBridge.OnFillFieldValuesFromExistingData_OnAfterSetStartingDate(StartingDate);

        NoSeries.ChangeCompany(CompanyName);
        NoSeries.SetLoadFields(Code, Description, "Default Nos.", "Manual Nos.", "Date Order");
        if not NoSeries.Get(Value) then begin
            NoSeriesAdministration.Validate("Starting Date", StartingDate);
            NoSeriesAdministration.Validate("No. Series No. Length", MaxStrLen(NoSeriesAdministration."Starting No."));
            NoSeriesAdministration.Validate("No. Series Year Sign", Format(Date2DWY(NoSeriesAdministration."Starting Date", 3)));
            NoSeriesAdministration.Modify(true);
            exit;
        end;

        NoSeriesAdministration.Validate("No. Series Code", NoSeries.Code);
        NoSeriesAdministration.Validate("No. Series Description", NoSeries.Description);
        NoSeriesAdministration.Validate("Default Nos.", NoSeries."Default Nos.");
        NoSeriesAdministration.Validate("Manual Nos.", NoSeries."Manual Nos.");
        NoSeriesAdministration.Validate("Date Order", NoSeries."Date Order");
        NoSeriesAdministration.Validate("Starting Date", StartingDate);

        this.FillNoSeriesLineValues(CompanyName, NoSeries.Code, NoSeriesAdministration);

        NoSeriesAdministration.Validate("No. Series Year Sign", Format(Date2DWY(NoSeriesAdministration."Starting Date", 3)));

        NoSeriesAdminEventBridge.OnFillFieldValuesFromExistingData_OnBeforeModify(NoSeriesAdministration);
        NoSeriesAdministration.Modify(true);
    end;

    local procedure FillNoSeriesLineValues(CompanyName: Text[50]; NoSeriesCode: Code[20]; var NoSeriesAdministration: Record "No. Series Administration")
    var
        NoSeriesLine: Record "No. Series Line";
    begin
        NoSeriesLine.Reset();
        NoSeriesLine.ChangeCompany(CompanyName);
        NoSeriesLine.SetRange("Series Code", NoSeriesCode);
        NoSeriesLine.SetLoadFields("Starting Date", "Increment-by No.", Implementation, "Starting No.", "Ending No.", "Warning No.");
        if not NoSeriesLine.FindLast() then
            exit;

        if NoSeriesLine."Starting Date" > NoSeriesAdministration."Starting Date" then
            NoSeriesAdministration.Validate("Starting Date", NoSeriesLine."Starting Date");
        NoSeriesAdministration.Validate("Increment-by No.", NoSeriesLine."Increment-by No.");
        NoSeriesAdministration.Validate(Implementation, NoSeriesLine.Implementation);
        NoSeriesAdministration.Validate("Starting No.", NoSeriesLine."Starting No.");
        NoSeriesAdministration.Validate("Ending No.", NoSeriesLine."Ending No.");
        NoSeriesAdministration.Validate("Warning No.", NoSeriesLine."Warning No.");
        if NoSeriesLine."Starting No." <> '' then
            NoSeriesAdministration.Validate("No. Series No. Length", StrLen(NoSeriesLine."Starting No."))
        else
            NoSeriesAdministration.Validate("No. Series No. Length", MaxStrLen(NoSeriesAdministration."Starting No."));
    end;

    var
        ConfirmManagement: Codeunit "Confirm Management";
        NoSeriesAdminEventBridge: Codeunit "No Series Admin Event Bridge";
        NoSeriesAdminMetadataMgt: Codeunit "No Series Admin Metadata Mgt";
        NoSeriesAdministrationKeyTxt: Label 'Company Name=%1, Table No.=%2, Field No.=%3', Comment = '%1 is the company name, %2 is the table number, and %3 is the field number.';
}