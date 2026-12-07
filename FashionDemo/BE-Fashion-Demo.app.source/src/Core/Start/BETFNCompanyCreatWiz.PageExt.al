namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Utilities;
using System.Environment;
using System.Utilities;

#pragma warning disable AC0031
pageextension 5241182 BETFNCompanyCreatWiz extends "Company Creation Wizard"
{
    layout
    {
        addlast(DemoData)
        {
            group(BETFNFashionExtended)
            {
                ShowCaption = false;
                Visible = true;
                group(BETFNFashionExtendedInner)
                {
                    Caption = 'BE Fashion Demo Options';
                    InstructionalText = 'Select the data creation type for BE Fashion demo data.';
                    field(BETFNDataCreationType; TempFashionDemoDataSetup."Data Creation Type")
                    {
                        ApplicationArea = All;
                        Caption = 'Fashion Data Creation Type';
                        ToolTip = 'Specifies whether minimal or extended fashion demo data should be created.';
                    }
                    field(BETFNChangeDefaultValues; TempFashionDemoDataSetup."Change Default Values")
                    {
                        ApplicationArea = All;
                        Caption = 'Change Default Table Values';
                        ToolTip = 'Specifies whether the Demo Tool changes default values for certain setup tables in the new company. This is intended for demo purposes only, not for production environments.';
                    }
                    group(BETFNFashionDemoIC)
                    {
                        Caption = 'Fashion Demo Intercompany Options';
                        InstructionalText = 'Only this company is created. Create the first company of the intercompany drop shipment scenario without an IC partner company. When it is finished, create the second company with the opposite IC role and select the first company as IC partner company. The second company then completes the IC setup of the first company.';
                        field(BETFNDemoICRole; TempFashionDemoDataSetup."Demo IC Role")
                        {
                            ApplicationArea = All;
                            Caption = 'IC Role of this Company';
                            ToolTip = 'Specifies whether this company is set up as IC warehouse or IC sales company.';

                            trigger OnValidate()
                            begin
                                TempFashionDemoDataSetup."IC Partner Company Name" := '';
                                ICPartnerCompanyNameEditable := TempFashionDemoDataSetup."Demo IC Role" <> TempFashionDemoDataSetup."Demo IC Role"::"No Setup";
                                UpdatePartnerICRole();
                            end;
                        }
                        field(BETFNICPartnerCompanyName; TempFashionDemoDataSetup."IC Partner Company Name")
                        {
                            ApplicationArea = All;
                            Caption = 'IC Partner Company';
                            ToolTip = 'Specifies an existing company with the opposite IC role that becomes the IC partner of this company. Only companies with BE Fashion demo data, the opposite IC role and no IC partner company yet can be selected. Leave the field empty if the partner company does not exist yet.';
                            Editable = ICPartnerCompanyNameEditable;

                            trigger OnLookup(var Text: Text): Boolean
                            begin
                                exit(LookupICPartnerCompany(Text));
                            end;

                            trigger OnValidate()
                            begin
                                CheckICPartnerCompany(TempFashionDemoDataSetup."IC Partner Company Name");
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        modify(ActionFinish)
        {
            trigger OnBeforeAction()
            var
                CompanyCreatWizState: Codeunit "Company CreatWiz State";
                ConfirmManagement: Codeunit "Confirm Management";
                ConfirmDefaultValuesQst: Label 'Warning: You are about to change default values in setup tables of the new company. This is intended for demo purposes only, not for production environments. Do you want to continue?';
                DataCreationTypeRequiredErr: Label 'You must select a Fashion Data Creation Type before continuing.';
            begin
                if TempFashionDemoDataSetup."Data Creation Type" = TempFashionDemoDataSetup."Data Creation Type"::" " then
                    Error(DataCreationTypeRequiredErr);

                if TempFashionDemoDataSetup."Demo IC Role" <> TempFashionDemoDataSetup."Demo IC Role"::"No Setup" then
                    CheckICPartnerCompany(TempFashionDemoDataSetup."IC Partner Company Name");

                if TempFashionDemoDataSetup."Change Default Values" then
                    if not ConfirmManagement.GetResponseOrDefault(ConfirmDefaultValuesQst, false) then
                        Error('');

                CompanyCreatWizState.Set(TempFashionDemoDataSetup);
            end;
        }
    }

    var
        TempFashionDemoDataSetup: Record "Fashion Demo Data Setup" temporary;
        ICPartnerCompanyNameEditable: Boolean;
        PartnerICRole: Enum "Demo IC Role";

    trigger OnOpenPage()
    begin
        TempFashionDemoDataSetup.Init();
        TempFashionDemoDataSetup."Data Creation Type" := TempFashionDemoDataSetup."Data Creation Type"::Minimal;
        TempFashionDemoDataSetup."Change Default Values" := true;
        TempFashionDemoDataSetup."Demo IC Role" := TempFashionDemoDataSetup."Demo IC Role"::"No Setup";
        TempFashionDemoDataSetup."IC Partner Company Name" := '';
        TempFashionDemoDataSetup.Insert(false);
    end;

    local procedure LookupICPartnerCompany(var Text: Text): Boolean
    var
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        NoICPartnerCompanyMsg: Label 'There is no company with the IC role %1 that can be used as IC partner company. Leave the field empty. The IC partner company completes the IC setup of this company when it is created later.', Comment = '%1 = Demo IC Role';
    begin
        if not FillICPartnerCompanies(TempNameValueBuffer) then begin
            Message(NoICPartnerCompanyMsg, PartnerICRole);
            exit(false);
        end;

        if not PositionOnSelectedICPartnerCompany(TempNameValueBuffer) then
            exit(false);

        if Page.RunModal(Page::"Name/Value Lookup", TempNameValueBuffer) <> Action::LookupOK then
            exit(false);

        Text := TempNameValueBuffer.Name;
        exit(true);
    end;

    local procedure FillICPartnerCompanies(var TempNameValueBuffer: Record "Name/Value Buffer" temporary): Boolean
    var
        Company: Record Company;
    begin
        Company.SetLoadFields(Name, "Display Name");
        if Company.FindSet() then
            repeat
                if GetICPartnerCompanyError(Company.Name) = '' then
                    TempNameValueBuffer.AddNewEntry(Company.Name, Company."Display Name");
            until Company.Next() = 0;
        exit(not TempNameValueBuffer.IsEmpty());
    end;

    local procedure PositionOnSelectedICPartnerCompany(var TempNameValueBuffer: Record "Name/Value Buffer" temporary): Boolean
    var
        Found: Boolean;
    begin
        TempNameValueBuffer.SetRange(Name, TempFashionDemoDataSetup."IC Partner Company Name");
        Found := TempNameValueBuffer.FindFirst();
        TempNameValueBuffer.SetRange(Name);
        if not Found then
            Found := TempNameValueBuffer.FindFirst();
        exit(Found);
    end;

    local procedure CheckICPartnerCompany(PartnerCompanyName: Text[30])
    var
        ErrorText: Text;
    begin
        ErrorText := GetICPartnerCompanyError(PartnerCompanyName);
        if ErrorText <> '' then
            Error(ErrorInfo.Create(ErrorText));
    end;

    local procedure GetICPartnerCompanyError(PartnerCompanyName: Text[30]): Text
    var
        Company: Record Company;
        PartnerDemoDataSetup: Record "Fashion Demo Data Setup";
        AssistedCompanySetup: Codeunit "Assisted Company Setup";
        ICPartnerCompanyMissingErr: Label 'The IC partner company %1 does not exist. Create the IC partner company first or leave the field empty.', Comment = '%1 = Company Name';
        ICPartnerSetupInProgressErr: Label 'The setup of the IC partner company %1 is still in progress. Wait until it is finished.', Comment = '%1 = Company Name';
        ICPartnerNoFashionDemoErr: Label 'The company %1 was not created with BE Fashion demo data and cannot be used as IC partner company.', Comment = '%1 = Company Name';
        ICPartnerWrongRoleErr: Label 'The company %1 must have the IC role %2 to be used as IC partner company.', Comment = '%1 = Company Name, %2 = Demo IC Role';
        ICPartnerAlreadyLinkedErr: Label 'The company %1 is already linked to the IC partner company %2.', Comment = '%1 = Company Name, %2 = Company Name';
    begin
        if PartnerCompanyName = '' then
            exit('');

        Company.SetRange(Name, PartnerCompanyName);
        if Company.IsEmpty() then
            exit(StrSubstNo(ICPartnerCompanyMissingErr, PartnerCompanyName));
        if AssistedCompanySetup.IsCompanySetupInProgress(PartnerCompanyName) then
            exit(StrSubstNo(ICPartnerSetupInProgressErr, PartnerCompanyName));

        PartnerDemoDataSetup.ChangeCompany(PartnerCompanyName);
        PartnerDemoDataSetup.SetLoadFields("Demo IC Role", "IC Partner Company Name");
        if not PartnerDemoDataSetup.Get() then
            exit(StrSubstNo(ICPartnerNoFashionDemoErr, PartnerCompanyName));
        if PartnerDemoDataSetup."Demo IC Role" <> PartnerICRole then
            exit(StrSubstNo(ICPartnerWrongRoleErr, PartnerCompanyName, PartnerICRole));
        if PartnerDemoDataSetup."IC Partner Company Name" <> '' then
            exit(StrSubstNo(ICPartnerAlreadyLinkedErr, PartnerCompanyName, PartnerDemoDataSetup."IC Partner Company Name"));
        exit('');
    end;

    local procedure UpdatePartnerICRole()
    begin
        case TempFashionDemoDataSetup."Demo IC Role" of
            TempFashionDemoDataSetup."Demo IC Role"::"IC Warehouse":
                PartnerICRole := PartnerICRole::"IC Sales";
            TempFashionDemoDataSetup."Demo IC Role"::"IC Sales":
                PartnerICRole := PartnerICRole::"IC Warehouse";
            else
                PartnerICRole := PartnerICRole::"No Setup";
        end;
    end;
}
#pragma warning restore AC0031
