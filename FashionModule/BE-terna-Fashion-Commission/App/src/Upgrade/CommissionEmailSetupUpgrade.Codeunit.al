namespace BeTerna.Fashion.Commission.Upgrade;

using Microsoft.Foundation.Reporting;
using Microsoft.Purchases.Vendor;
using Microsoft.Sales.Customer;
using System.Environment.Configuration;
using System.Reflection;
using System.Upgrade;
using BeTerna.Fashion.Commission.Settlement;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595074 CommissionEmailSetupUpgrade
{
    Access = Internal;
    Permissions = tabledata "Report Selections" = ri,
        tabledata "Custom Report Selection" = ri,
        tabledata "Report Layout Selection" = r,
        tabledata "Tenant Report Layout Selection" = r;

    var
        IncompatibleSetupErr: Label 'Commission email setup cannot be migrated automatically for %1 (report %2). Keep the legacy setup and configure compatible Commission Settlement report selections and layouts before retrying.', Comment = '%1 = Report selection context, %2 = Legacy report ID';
        IncompleteTargetErr: Label 'The Commission Settlement report selections for %1 must provide a module-compatible PDF attachment and email body. Complete the target setup before retrying; legacy selections have not been merged.', Comment = '%1 = Report selection context';
        MissingLayoutErr: Label 'The Commission Calculation Agent report must provide exactly one built-in %1 layout before commission email setup can be migrated.', Comment = '%1 = Layout format';
        StandardContextLbl: Label 'standard report selections';
        RecipientContextLbl: Label 'source table %1, account %2', Comment = '%1 = Customer or vendor table ID, %2 = Account number';

    internal procedure RunPerCompany()
    var
        UpgradeTag: Codeunit "Upgrade Tag";
    begin
        if UpgradeTag.HasUpgradeTag(GetUpgradeTag()) then
            exit;

        CopyStandardSelections();
        CopyRecipientSelections();
        UpgradeTag.SetUpgradeTag(GetUpgradeTag());
    end;

    local procedure CopyStandardSelections()
    var
        LegacySelection: Record "Report Selections";
        TargetSelection: Record "Report Selections";
        AttachmentLayout: Record "Report Layout List";
        BodyLayout: Record "Report Layout List";
        RequiresEmailSetup: Boolean;
    begin
#pragma warning disable AL0432
        LegacySelection.SetRange(Usage, Enum::"Report Selection Usage"::"BET FN Commission");
#pragma warning restore AL0432
        if not LegacySelection.FindSet() then
            exit;

        RequiresEmailSetup := StandardUsesEmail(LegacySelection);
        TargetSelection.SetRange(Usage, Enum::"Report Selection Usage"::"BETFN Commission Settlement");
        if not TargetSelection.IsEmpty() then begin
            if RequiresEmailSetup then
                ValidateTargetEmailContext(Database::Customer, '', StandardContextLbl);
            exit;
        end;

        ValidateInheritedLegacyLayout(StandardContextLbl);
        GetModuleLayout(AttachmentLayout, false);
        GetModuleLayout(BodyLayout, true);
        repeat
            ValidateLegacySelection(
                LegacySelection."Report ID", LegacySelection."Custom Report Layout Code", LegacySelection."Email Body Layout Code",
                LegacySelection."Report Layout Name", LegacySelection."Report Layout AppID",
                LegacySelection."Email Body Layout Name", LegacySelection."Email Body Layout AppID", StandardContextLbl);
            if LegacySelection."Email Body Layout Type" <> LegacySelection."Email Body Layout Type"::"Custom Report Layout" then
                Error(IncompatibleSetupErr, StandardContextLbl, LegacySelection."Report ID");

            TargetSelection := LegacySelection;
            TargetSelection.Validate(Usage, Enum::"Report Selection Usage"::"BETFN Commission Settlement");
            TargetSelection.Validate("Report ID", Report::CommissionCalculationAgent);
            TargetSelection.Validate("Report Layout Name", AttachmentLayout.Name);
            TargetSelection.Validate("Report Layout AppID", AttachmentLayout."Application ID");
            TargetSelection.Validate("Email Body Layout Name", BodyLayout.Name);
            TargetSelection.Validate("Email Body Layout AppID", BodyLayout."Application ID");
            TargetSelection.Insert(false);
        until LegacySelection.Next() = 0;
        if RequiresEmailSetup then
            ValidateTargetEmailContext(Database::Customer, '', StandardContextLbl);
    end;

    local procedure CopyRecipientSelections()
    var
        LegacySelection: Record "Custom Report Selection";
        PreviousSourceType: Integer;
        PreviousSourceNo: Code[20];
    begin
        PreviousSourceType := -1;
        PreviousSourceNo := '';
#pragma warning disable AL0432
        LegacySelection.SetRange(Usage, Enum::"Report Selection Usage"::"BET FN Commission");
#pragma warning restore AL0432
        LegacySelection.SetLoadFields("Source No.", "Source Type");
        if LegacySelection.FindSet() then
            repeat
                if (LegacySelection."Source Type" <> PreviousSourceType) or (LegacySelection."Source No." <> PreviousSourceNo) then begin
                    CopyRecipientContext(LegacySelection."Source Type", LegacySelection."Source No.");
                    PreviousSourceType := LegacySelection."Source Type";
                    PreviousSourceNo := LegacySelection."Source No.";
                end;
            until LegacySelection.Next() = 0;
    end;

    local procedure CopyRecipientContext(SourceType: Integer; SourceNo: Code[20])
    var
        LegacySelection: Record "Custom Report Selection";
        TargetSelection: Record "Custom Report Selection";
        AttachmentLayout: Record "Report Layout List";
        BodyLayout: Record "Report Layout List";
        Context: Text;
        RequiresEmailSetup: Boolean;
    begin
        Context := StrSubstNo(RecipientContextLbl, SourceType, SourceNo);
        if not (SourceType in [Database::Customer, Database::Vendor]) then
            Error(IncompatibleSetupErr, Context, 5079327);

        LegacySelection.SetRange("Source Type", SourceType);
        LegacySelection.SetRange("Source No.", SourceNo);
#pragma warning disable AL0432
        LegacySelection.SetRange(Usage, Enum::"Report Selection Usage"::"BET FN Commission");
#pragma warning restore AL0432
        LegacySelection.FindSet();
        RequiresEmailSetup := RecipientUsesEmail(LegacySelection);
        TargetSelection.SetRange("Source Type", SourceType);
        TargetSelection.SetRange("Source No.", SourceNo);
        TargetSelection.SetRange(Usage, Enum::"Report Selection Usage"::"BETFN Commission Settlement");
        if not TargetSelection.IsEmpty() then begin
            if RequiresEmailSetup then
                ValidateTargetEmailContext(SourceType, SourceNo, Context);
            exit;
        end;

        ValidateInheritedLegacyLayout(Context);
        GetModuleLayout(AttachmentLayout, false);
        LegacySelection.SetAutoCalcFields("Selected Contacts Filter");
        GetModuleLayout(BodyLayout, true);
        repeat
            ValidateLegacySelection(
                LegacySelection."Report ID", LegacySelection."Custom Report Layout Code", LegacySelection."Email Body Layout Code",
                LegacySelection."Email Attachment Layout Name", LegacySelection."Email Attachment Layout AppID",
                LegacySelection."Email Body Layout Name", LegacySelection."Email Body Layout AppID", Context);
            TargetSelection := LegacySelection;
            TargetSelection.Validate(Usage, Enum::"Report Selection Usage"::"BETFN Commission Settlement");
            TargetSelection.Validate("Report ID", Report::CommissionCalculationAgent);
            TargetSelection.Validate("Email Attachment Layout Name", AttachmentLayout.Name);
            TargetSelection.Validate("Email Attachment Layout AppID", AttachmentLayout."Application ID");
            TargetSelection.Validate("Email Body Layout Name", BodyLayout.Name);
            TargetSelection.Validate("Email Body Layout AppID", BodyLayout."Application ID");
            TargetSelection.Insert(false);
        until LegacySelection.Next() = 0;
        if RequiresEmailSetup then
            ValidateTargetEmailContext(SourceType, SourceNo, Context);
    end;

    local procedure StandardUsesEmail(LegacySelection: Record "Report Selections"): Boolean
    var
        HasAttachment: Boolean;
    begin
        LegacySelection.SetRange("Use for Email Attachment", true);
        HasAttachment := not LegacySelection.IsEmpty();
        LegacySelection.SetRange("Use for Email Attachment");
        LegacySelection.SetRange("Use for Email Body", true);
        exit(HasAttachment and not LegacySelection.IsEmpty());
    end;

    local procedure RecipientUsesEmail(LegacySelection: Record "Custom Report Selection"): Boolean
    begin
        LegacySelection.SetRange("Use for Email Attachment", true);
        if not LegacySelection.IsEmpty() then
            exit(true);
        LegacySelection.SetRange("Use for Email Attachment");
        LegacySelection.SetRange("Use for Email Body", true);
        exit(not LegacySelection.IsEmpty());
    end;

    local procedure ValidateTargetEmailContext(SourceType: Integer; SourceNo: Code[20]; Context: Text)
    var
        ReportSelections: Record "Report Selections";
        TempAttachmentSelections: Record "Report Selections" temporary;
        TempBodySelections: Record "Report Selections" temporary;
        HasAttachment: Boolean;
        HasBody: Boolean;
    begin
        if SourceType = Database::Vendor then begin
            HasAttachment := ReportSelections.FindEmailAttachmentUsageForVend(Enum::"Report Selection Usage"::"BETFN Commission Settlement", SourceNo, TempAttachmentSelections);
            HasBody := ReportSelections.FindEmailBodyUsageForVend(Enum::"Report Selection Usage"::"BETFN Commission Settlement", SourceNo, TempBodySelections);
        end else begin
            HasAttachment := ReportSelections.FindEmailAttachmentUsageForCust(Enum::"Report Selection Usage"::"BETFN Commission Settlement", SourceNo, TempAttachmentSelections);
            HasBody := ReportSelections.FindEmailBodyUsageForCust(Enum::"Report Selection Usage"::"BETFN Commission Settlement", SourceNo, TempBodySelections);
        end;
        if not (HasAttachment and HasBody) then
            Error(IncompleteTargetErr, Context);
        ValidateTargetReports(TempAttachmentSelections, Context);
        ValidateTargetReports(TempBodySelections, Context);
    end;

    local procedure ValidateTargetReports(var TempSelections: Record "Report Selections" temporary; Context: Text)
    begin
        if TempSelections.FindSet() then
            repeat
                if TempSelections."Report ID" in [0, 5079327] then
                    Error(IncompatibleSetupErr, Context, TempSelections."Report ID");
            until TempSelections.Next() = 0;
    end;

    local procedure ValidateInheritedLegacyLayout(Context: Text)
    begin
        ValidateInheritedCompanyLayout(CompanyName(), Context);
        ValidateInheritedCompanyLayout('', Context);
    end;

    local procedure ValidateInheritedCompanyLayout(SelectedCompanyName: Text; Context: Text)
    var
        LegacyLayoutSelection: Record "Report Layout Selection";
        TenantLayoutSelection: Record "Tenant Report Layout Selection";
    begin
        LegacyLayoutSelection.SetRange("Report ID", 5079327);
        LegacyLayoutSelection.SetRange("Company Name", SelectedCompanyName);
        LegacyLayoutSelection.SetFilter("Custom Report Layout Code", '<>%1', '');
        if not LegacyLayoutSelection.IsEmpty() then
            Error(IncompatibleSetupErr, Context, 5079327);

        TenantLayoutSelection.SetRange("Report ID", 5079327);
        TenantLayoutSelection.SetRange("Company Name", SelectedCompanyName);
        TenantLayoutSelection.SetLoadFields("App ID", "Header Part Name", "Layout Name", "Theme Part Name");
        if TenantLayoutSelection.FindSet() then
            repeat
                if (TenantLayoutSelection."Header Part Name" <> '') or (TenantLayoutSelection."Theme Part Name" <> '') then
                    Error(IncompatibleSetupErr, Context, 5079327);
                ValidateLegacyLayout(5079327, TenantLayoutSelection."Layout Name", TenantLayoutSelection."App ID", Context);
            until TenantLayoutSelection.Next() = 0;
    end;

    local procedure ValidateLegacySelection(ReportId: Integer; AttachmentLayoutCode: Code[20]; BodyLayoutCode: Code[20]; AttachmentLayoutName: Text[250]; AttachmentLayoutAppId: Guid; BodyLayoutName: Text[250]; BodyLayoutAppId: Guid; Context: Text)
    begin
        if (ReportId <> 5079327) or (AttachmentLayoutCode <> '') or (BodyLayoutCode <> '') then
            Error(IncompatibleSetupErr, Context, ReportId);
        ValidateLegacyLayout(ReportId, AttachmentLayoutName, AttachmentLayoutAppId, Context);
        ValidateLegacyLayout(ReportId, BodyLayoutName, BodyLayoutAppId, Context);
    end;

    local procedure ValidateLegacyLayout(ReportId: Integer; LayoutName: Text[250]; LayoutAppId: Guid; Context: Text)
    var
        ReportLayout: Record "Report Layout List";
        CoreAppId: Guid;
    begin
        if LayoutName = '' then
            exit;

        CoreAppId := '9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a';
        if LayoutAppId <> CoreAppId then
            Error(IncompatibleSetupErr, Context, ReportId);
        ReportLayout.SetRange("Report ID", ReportId);
        ReportLayout.SetRange(Name, LayoutName);
        ReportLayout.SetRange("Application ID", LayoutAppId);
        ReportLayout.SetRange("User Defined", false);
        if ReportLayout.IsEmpty() then
            Error(IncompatibleSetupErr, Context, ReportId);
    end;

    local procedure GetModuleLayout(var ReportLayout: Record "Report Layout List"; ForEmailBody: Boolean)
    var
        CurrentModule: ModuleInfo;
    begin
        NavApp.GetCurrentModuleInfo(CurrentModule);
        ReportLayout.SetRange("Report ID", Report::CommissionCalculationAgent);
        ReportLayout.SetRange("Application ID", CurrentModule.Id());
        ReportLayout.SetRange("User Defined", false);
        if ForEmailBody then
            ReportLayout.SetRange("Layout Format", ReportLayout."Layout Format"::Word)
        else
            ReportLayout.SetRange("Layout Format", ReportLayout."Layout Format"::RDLC);
        if ReportLayout.Count() <> 1 then
            Error(MissingLayoutErr, ReportLayout.GetFilter("Layout Format"));
        if not ReportLayout.FindFirst() then
            Error(MissingLayoutErr, ReportLayout.GetFilter("Layout Format"));
    end;

    local procedure GetUpgradeTag(): Code[250]
    begin
        exit('BeFashion-Commission-EmailSetup-29.0-20261110');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Upgrade Tag", OnGetPerCompanyUpgradeTags, '', false, false)]
    local procedure "Upgrade Tag_OnGetPerCompanyUpgradeTags"(var PerCompanyUpgradeTags: List of [Code[250]])
    begin
        PerCompanyUpgradeTags.Add(GetUpgradeTag());
    end;
}