page 5079378 "Fashion Dimension 2"
{
    Caption = 'Fashion Dimension 2';
    PageType = List;
    SourceTable = "Fashion Dimension 2";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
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
        FashionSetup_GT: Record "Fashion Setup";
        FashionDim_GT: Record "Fashion Dimensions";
}

