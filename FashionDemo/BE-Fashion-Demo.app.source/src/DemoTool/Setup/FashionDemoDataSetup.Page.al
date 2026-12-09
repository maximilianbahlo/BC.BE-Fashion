namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Core;
using System.Environment;

page 5594404 "Fashion Demo Data Setup"
{
    Caption = 'Fashion Demo Data Setup';
    PageType = Card;
    SourceTable = "Fashion Demo Data Setup";
    ApplicationArea = All;
    UsageCategory = Administration;
    Extensible = true;
    InherentPermissions = X;
    InherentEntitlements = X;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(PK; Rec.PK)
                {
                    Visible = false;
                }
                field("Data Creation Type"; Rec."Data Creation Type")
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Enforce German Language"; Rec."Enforce German Language")
                {
                }
                field("Demo IC Role"; Rec."Demo IC Role")
                {
                }
                field("IC Partner Company Name"; Rec."IC Partner Company Name")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(InitializeFashionSetup)
            {
                ApplicationArea = All;
                Caption = 'Initialize Fashion Setup';
                Image = Setup;
                ToolTip = 'Applies demo-specific values to Fashion Setup for the current company.';

                trigger OnAction()
                var
                    CompanySetup: Codeunit "Company Setup";
                begin
                    CompanySetup.ApplyDemoFashionSetupValues();
                    Message(FashionSetupInitializedMsg);
                end;
            }
            action(RunDevDemoData)
            {
                ApplicationArea = All;
                Caption = 'Run Dev Demo Data';
                Image = TestFile;
                Enabled = IsDevEnvironment;
                ToolTip = 'Only for dev purposes.';

                trigger OnAction()
                var
                    DevDemoDataRunner: Codeunit "Dev Demo Data Runner";
                begin
                    DevDemoDataRunner.Run();
                    Message(DevDemoDataCompletedMsg);
                end;
            }
        }
        area(Promoted)
        {
            actionref(InitializeFashionSetup_Promoted; InitializeFashionSetup)
            {
            }
            actionref(RunDevDemoData_Promoted; RunDevDemoData)
            {
            }
        }
    }

    var
        FashionSetupInitializedMsg: Label 'Demo values were applied to Fashion Setup.';
        DevDemoDataCompletedMsg: Label 'Dev demo data was created successfully.';
        IsDevEnvironment: Boolean;

    trigger OnOpenPage()
    var
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;
        IsDevEnvironment := not EnvironmentInformation.IsSaaSInfrastructure() and EnvironmentInformation.IsSandbox();
    end;
}