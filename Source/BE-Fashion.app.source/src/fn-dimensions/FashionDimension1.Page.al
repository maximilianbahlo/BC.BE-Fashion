page 5079371 "Fashion Dimension 1"
{
    Caption = 'Fashion Dimension 1';
    PageType = List;
    SourceTable = "Fashion Dimension 1";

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
        if FashionSetup_GT.FDim1 <> '' then begin
            FashionDim_GT.Get(FashionSetup_GT.FDim1);
            if FashionDim_GT.Name <> '' then
                CurrPage.Caption(FashionDim_GT.Name)
            else
                CurrPage.Caption(FashionSetup_GT.FDim1);
        end;
    end;

    var
        FashionSetup_GT: Record "Fashion Setup";
        FashionDim_GT: Record "Fashion Dimensions";
}

