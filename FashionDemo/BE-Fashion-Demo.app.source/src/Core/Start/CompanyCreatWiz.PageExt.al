namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Utilities;
using System.Utilities;

#pragma warning disable AC0031
pageextension 5240882 "Company Creat Wiz" extends "Company Creation Wizard"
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
                    field(BETFNDataCreationType; FashionDemoDataSetup."Data Creation Type")
                    {
                        ApplicationArea = All;
                        Caption = 'Fashion Data Creation Type';
                        ToolTip = 'Specifies whether minimal or extended fashion demo data should be created.';
                    }
                    field(BETFNChangeDefaultValues; FashionDemoDataSetup."Change Default Values")
                    {
                        ApplicationArea = All;
                        Caption = 'Change Default Table Values';
                        ToolTip = 'Specifies whether the Demo Tool changes default values for certain setup tables. This is intended for demo purposes only, not for production environments.';

                        trigger OnValidate()
                        var
                            CompanySetup: Codeunit "Company Setup";
                        begin
                            if FashionDemoDataSetup."Change Default Values" then
                                CompanySetup.ApplyDemoFashionSetupValues();
                        end;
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
                ConfirmManagement: Codeunit "Confirm Management";
                ConfirmDefaultValuesQst: Label 'Warning: You are about to change default values in setup tables. This is intended for demo purposes only, not for production environments. If you do not want the default values on the tables, you must uninstall the Demo App. Do you want to continue?';
                DataCreationTypeRequiredErr: Label 'You must select a Fashion Data Creation Type before continuing.';
            begin
                if FashionDemoDataSetup."Data Creation Type" = FashionDemoDataSetup."Data Creation Type"::" " then
                    Error(DataCreationTypeRequiredErr);

                FashionDemoDataSetup.Modify(true);

                if FashionDemoDataSetup."Change Default Values" then
                    if not ConfirmManagement.GetResponseOrDefault(ConfirmDefaultValuesQst, false) then
                        Error('');
            end;
        }
    }

    var
        FashionDemoDataSetup: Record "Fashion Demo Data Setup";

    trigger OnOpenPage()
    begin
        if not FashionDemoDataSetup.Get() then begin
            FashionDemoDataSetup.Init();
            FashionDemoDataSetup.Insert(true);
        end;

        FashionDemoDataSetup.Validate("Data Creation Type", FashionDemoDataSetup."Data Creation Type"::Minimal);
        FashionDemoDataSetup.Validate("Change Default Values", true);
        FashionDemoDataSetup.Modify(true);
    end;
}
#pragma warning restore AC0031
