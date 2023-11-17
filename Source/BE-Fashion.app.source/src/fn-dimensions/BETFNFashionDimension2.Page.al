/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079378 "BET FN Fashion Dimension 2"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Dimension 2';
    PageType = List;
    SourceTable = "BET FN Fashion Dimension 2";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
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
        if FashionSetup_GT.FDim2 <> '' then begin
            FashionDim_GT.Get(FashionSetup_GT.FDim2);
            if FashionDim_GT.Name <> '' then
                CurrPage.Caption(FashionDim_GT.Name)
            else
                CurrPage.Caption(FashionSetup_GT.FDim2);
        end;
    end;

    var
        FashionDim_GT: Record "BET FN Fashion Dimensions";
        FashionSetup_GT: Record "BET FN Fashion Setup";
}

