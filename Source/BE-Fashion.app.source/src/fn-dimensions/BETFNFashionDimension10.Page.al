/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079386 "BET FN Fashion Dimension 10"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Fashion Dimension 10';
    PageType = List;
    SourceTable = "BET FN Fashion Dimension 10";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        FashionSetup_GT.Get();
        if FashionSetup_GT.FDim10 <> '' then begin
            FashionDim_GT.Get(FashionSetup_GT.FDim10);
            if FashionDim_GT.Name <> '' then
                CurrPage.Caption(FashionDim_GT.Name)
            else
                CurrPage.Caption(FashionSetup_GT.FDim10);
        end;
    end;

    var
        FashionSetup_GT: Record "BET FN Fashion Setup";
        FashionDim_GT: Record "BET FN Fashion Dimensions";
}

