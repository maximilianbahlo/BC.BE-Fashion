namespace BeTerna.Fashion.Demo.Core;

using BeTerna.Fashion.Demo.Tool;
using Microsoft.Utilities;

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
                }
            }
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
        FashionDemoDataSetup.Modify(true);
    end;
}
