namespace BeTerna.Fashion.NoSeriesManagement;

using Microsoft.Utilities;
using System.Environment;
using System.Utilities;

codeunit 5594898 "No Series Admin Actions"
{
    Access = Internal;
    Permissions =
        tabledata Company = R,
        tabledata "No. Series Administration" = RIMD;

    internal procedure SetToProcess(var NoSeriesAdministration: Record "No. Series Administration"; ToProcess: Boolean)
    var
        SetToProcessQst: Label 'Set "To Process" to %1 for selected records?', Comment = '%1 - YES/NO';
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(SetToProcessQst, ToProcess), false) then
            exit;

        NoSeriesAdministration.ModifyAll("To Process", ToProcess, true);
    end;

    internal procedure SetProcessed(var NoSeriesAdministration: Record "No. Series Administration"; Processed: Boolean)
    var
        SetProcessedQst: Label 'Set "Processed" to %1 for selected records?', Comment = '%1 - YES/NO';
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(SetProcessedQst, Processed), false) then
            exit;

        NoSeriesAdministration.ModifyAll("Processed", Processed, true);
        this.SetProcessedMetadata(NoSeriesAdministration, Processed);
    end;

    internal procedure CopyLinesFromOneCompanyToOtherCompanies()
    var
        CompanySource: Record Company;
        CompanyTarget: Record Company;
        CopyFromCompanyToCompaniesQst: Label 'Copy all lines from one company to other companies (the lines of the selected target companies will be complete deleted!).\Continue?';
    begin
        if not ConfirmManagement.GetResponse(CopyFromCompanyToCompaniesQst, false) then
            exit;

        if not this.SelectSourceCompany(CompanySource) then
            exit;

        if not this.SelectTargetCompanies(CompanySource, CompanyTarget) then
            exit;

        repeat
            this.CopyAdministrationLinesToTargetCompany(CompanySource, CompanyTarget);
        until CompanyTarget.Next() = 0;
    end;

    internal procedure OpenSetup(NoSeriesAdministration: Record "No. Series Administration")
    var
        RecordRef: RecordRef;
    begin
        if not this.TryEnsureSetupRecord(NoSeriesAdministration, RecordRef) then
            exit;

        this.OpenSetupRecord(NoSeriesAdministration, RecordRef);
    end;

    local procedure SetProcessedMetadata(var NoSeriesAdministration: Record "No. Series Administration"; Processed: Boolean)
    begin
        if Processed then begin
            NoSeriesAdministration.ModifyAll("Processed (User)", CopyStr(UserId(), 1, MaxStrLen(NoSeriesAdministration."Processed (User)")), true);
            NoSeriesAdministration.ModifyAll("Processed (Date)", Today(), true);
            NoSeriesAdministration.ModifyAll("Processed (Time)", Time(), true);
        end else begin
            NoSeriesAdministration.ModifyAll("Processed (User)", '', true);
            NoSeriesAdministration.ModifyAll("Processed (Date)", 0D, true);
            NoSeriesAdministration.ModifyAll("Processed (Time)", 0T, true);
        end;
    end;

    local procedure SelectSourceCompany(var CompanySource: Record Company): Boolean
    begin
        exit(Page.RunModal(Page::"Company View", CompanySource) = Action::LookupOK);
    end;

    local procedure SelectTargetCompanies(CompanySource: Record Company; var CompanyTarget: Record Company): Boolean
    var
        CompanyView: Page "Company View";
    begin
        CompanyView.LookupMode(true);
        CompanyTarget.FilterGroup(2);
        CompanyTarget.SetFilter("Name", '<>%1', CompanySource."Name");
        CompanyTarget.FilterGroup(0);
        CompanyView.SetTableView(CompanyTarget);
        if CompanyView.RunModal() <> Action::LookupOK then
            exit(false);

        CompanyView.SetSelection(CompanyTarget);
        exit(CompanyTarget.Find('-'));
    end;

    local procedure CopyAdministrationLinesToTargetCompany(CompanySource: Record Company; CompanyTarget: Record Company)
    var
        NoSeriesAdministrationSource: Record "No. Series Administration";
    begin
        this.DeleteTargetAdministrationLines(CompanyTarget);

        NoSeriesAdministrationSource.Reset();
        NoSeriesAdministrationSource.SetRange("Company Name", CompanySource."Name");
        if NoSeriesAdministrationSource.FindSet() then
            repeat
                this.CopyAdministrationLine(NoSeriesAdministrationSource, CompanyTarget."Name");
            until NoSeriesAdministrationSource.Next() = 0;
    end;

    local procedure DeleteTargetAdministrationLines(CompanyTarget: Record Company)
    var
        NoSeriesAdministrationTarget: Record "No. Series Administration";
    begin
        NoSeriesAdministrationTarget.Reset();
        NoSeriesAdministrationTarget.SetRange("Company Name", CompanyTarget."Name");
        if not NoSeriesAdministrationTarget.IsEmpty() then
            NoSeriesAdministrationTarget.DeleteAll(true);
    end;

    local procedure CopyAdministrationLine(NoSeriesAdministrationSource: Record "No. Series Administration"; CompanyName: Text[50])
    var
        NoSeriesAdministrationTarget: Record "No. Series Administration";
    begin
        NoSeriesAdministrationTarget.Init();
        NoSeriesAdministrationTarget := NoSeriesAdministrationSource;
        NoSeriesAdministrationTarget.Validate("Company Name", CompanyName);
        NoSeriesAdministrationTarget.Validate("To Process", false);
        NoSeriesAdministrationTarget.Validate("Processed", false);
        NoSeriesAdministrationTarget.Validate("Processed (User)", '');
        NoSeriesAdministrationTarget.Validate("Processed (Date)", 0D);
        NoSeriesAdministrationTarget.Validate("Processed (Time)", 0T);
        NoSeriesAdministrationTarget.Insert(true);
    end;

    local procedure TryEnsureSetupRecord(NoSeriesAdministration: Record "No. Series Administration"; var RecordRef: RecordRef): Boolean
    var
        SetUpNotInitializedQst: Label 'Setup is not initialized. Should it be initialized now?';
    begin
        if NoSeriesAdminMetadataMgt.CheckIfSetupIsFound(NoSeriesAdministration."Table No.", NoSeriesAdministration."Company Name", RecordRef) then
            exit(true);

        if not ConfirmManagement.GetResponse(SetUpNotInitializedQst, false) then
            exit(false);

        RecordRef.Init();
        RecordRef.Insert();
        exit(true);
    end;

    local procedure OpenSetupRecord(NoSeriesAdministration: Record "No. Series Administration"; RecordRef: RecordRef)
    var
        VariantRecord: Variant;
    begin
        VariantRecord := RecordRef;
        if CompanyName() <> NoSeriesAdministration."Company Name" then
            Hyperlink(GetUrl(ClientType::Current, NoSeriesAdministration."Company Name", ObjectType::Page, this.GetPageID(RecordRef), RecordRef))
        else
            PageManagement.PageRunModal(VariantRecord);
    end;

    local procedure GetPageID(RecordRef: RecordRef): Integer
    var
        PageID: Integer;
    begin
        PageID := PageManagement.GetConditionalCardPageID(RecordRef);

        if PageID = 0 then
            PageID := PageManagement.GetDefaultCardPageID(RecordRef.Number());
        if PageID = 0 then
            PageID := PageManagement.GetConditionalListPageID(RecordRef, true);
        if PageID = 0 then
            PageID := PageManagement.GetDefaultLookupPageID(RecordRef.Number());

        NoSeriesAdminEventBridge.OnGetPageID_OnBeforeExit(RecordRef, PageID);
        exit(PageID);
    end;

    var
        ConfirmManagement: Codeunit "Confirm Management";
        PageManagement: Codeunit "Page Management";
        NoSeriesAdminEventBridge: Codeunit "No Series Admin Event Bridge";
        NoSeriesAdminMetadataMgt: Codeunit "No Series Admin Metadata Mgt";
}