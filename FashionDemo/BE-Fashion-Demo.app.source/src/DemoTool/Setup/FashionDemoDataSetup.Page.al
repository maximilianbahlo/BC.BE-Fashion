namespace BeTerna.Fashion.Demo.Tool;

using BeTerna.Fashion.Demo.Core;

page 5594404 "Fashion Demo Data Setup"
{
    PageType = Card;
    SourceTable = "Fashion Demo Data Setup";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    InherentPermissions = X;
    InherentEntitlements = X;

    layout
    {
        area(Content)
        {
            group(General)
            {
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
        }
        area(Promoted)
        {
            actionref(InitializeFashionSetup_Promoted; InitializeFashionSetup)
            {
            }
        }
    }

    var
        FashionSetupInitializedMsg: Label 'Demo values were applied to Fashion Setup.';

    trigger OnOpenPage()
    var
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;
    end;
}