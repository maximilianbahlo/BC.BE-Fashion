namespace BeTerna.Fashion.Demo.Intercompany;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Intercompany.Partner;
using Microsoft.Inventory.Location;
using System.Environment;

// Runs in the second company of an IC pair and completes the partner-dependent setup of the first company,
// which was created without an IC partner company.
codeunit 5594407 "Link IC Partner Company"
{
    Access = Internal;
    Permissions =
        tabledata Company = r,
        tabledata "Fashion Demo Data Setup" = rm,
        tabledata "IC Partner" = rm,
        tabledata Location = rm;

    var
        IntercompanyLabels: Codeunit "Intercompany Labels";

    trigger OnRun()
    var
        Company: Record Company;
        DemoToolHelper: Codeunit "Demo Tool Helper";
        InventoryGeneralLabelMgmt: Codeunit "Inventory General Label Mgmt";
        PartnerCompanyName: Text[30];
        OwnCompanyName: Text[30];
    begin
        PartnerCompanyName := DemoToolHelper.GetICPartnerCompanyName();
        if PartnerCompanyName = '' then
            exit;
        Company.SetRange(Name, PartnerCompanyName);
        if Company.IsEmpty() then
            exit;

        OwnCompanyName := CopyStr(CompanyName(), 1, MaxStrLen(OwnCompanyName));

        case DemoToolHelper.GetDemoICRole() of
            Enum::"Demo IC Role"::"IC Warehouse":
                begin
                    if not SetPartnerDemoDataSetup(PartnerCompanyName, Enum::"Demo IC Role"::"IC Sales", OwnCompanyName) then
                        exit;
                    SetPartnerICPartnerInbox(PartnerCompanyName, IntercompanyLabels.GetICPartnerWarehouseTok(), OwnCompanyName);
                    SetPartnerLocationAttachedTo(PartnerCompanyName, InventoryGeneralLabelMgmt.GetDirektTok(), OwnCompanyName);
                end;
            Enum::"Demo IC Role"::"IC Sales":
                begin
                    if not SetPartnerDemoDataSetup(PartnerCompanyName, Enum::"Demo IC Role"::"IC Warehouse", OwnCompanyName) then
                        exit;
                    SetPartnerICPartnerInbox(PartnerCompanyName, IntercompanyLabels.GetICPartnerSalesTok(), OwnCompanyName);
                end;
        end;
    end;

    // The validation triggers of these fields only use the record itself or the cross-company Company table,
    // so they can safely run on records of the partner company opened with ChangeCompany.
    local procedure SetPartnerDemoDataSetup(PartnerCompanyName: Text[30]; ExpectedPartnerICRole: Enum "Demo IC Role"; OwnCompanyName: Text[30]): Boolean
    var
        PartnerDemoDataSetup: Record "Fashion Demo Data Setup";
    begin
        PartnerDemoDataSetup.ChangeCompany(PartnerCompanyName);
        if not PartnerDemoDataSetup.Get() then
            exit(false);
        if PartnerDemoDataSetup."Demo IC Role" <> ExpectedPartnerICRole then
            exit(false);

        if PartnerDemoDataSetup."IC Partner Company Name" <> OwnCompanyName then begin
            PartnerDemoDataSetup.Validate("IC Partner Company Name", OwnCompanyName);
            PartnerDemoDataSetup.Modify(false);
        end;
        exit(true);
    end;

    local procedure SetPartnerICPartnerInbox(PartnerCompanyName: Text[30]; ICPartnerCode: Code[20]; InboxCompanyName: Text[30])
    var
        PartnerICPartner: Record "IC Partner";
    begin
        PartnerICPartner.ChangeCompany(PartnerCompanyName);
        if not PartnerICPartner.Get(ICPartnerCode) then
            exit;

        PartnerICPartner.Validate("Inbox Type", PartnerICPartner."Inbox Type"::Database);
        PartnerICPartner.Validate("Inbox Details", InboxCompanyName);
        PartnerICPartner.Modify(false);
    end;

    local procedure SetPartnerLocationAttachedTo(PartnerCompanyName: Text[30]; LocationCode: Code[10]; LogisticsCompanyName: Text[30])
    var
        PartnerLocation: Record Location;
    begin
        PartnerLocation.ChangeCompany(PartnerCompanyName);
        if not PartnerLocation.Get(LocationCode) then
            exit;

        PartnerLocation.Validate("BET FN Attached To Company", LogisticsCompanyName);
        PartnerLocation.Modify(false);
    end;
}
