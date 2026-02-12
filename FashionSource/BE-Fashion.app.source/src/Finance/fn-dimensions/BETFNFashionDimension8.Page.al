/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079384 "BET FN Fashion Dimension 8"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Dimension 8';
    PageType = List;
    SourceTable = "BET FN Fashion Dimension 8";
    AdditionalSearchTerms = 'Fashion Property 8';
    Extensible = true;
    Permissions = tabledata "BET FN Fashion Dimensions" = r,
                      tabledata "BET FN Fashion Setup" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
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
        if FashionSetup_GT.FDim8 <> '' then begin
            FashionDim_GT.Get(FashionSetup_GT.FDim8);
            if FashionDim_GT.Name <> '' then
                CurrPage.Caption(FashionDim_GT.Name)
            else
                CurrPage.Caption(FashionSetup_GT.FDim8);
        end;
    end;

    var
        FashionDim_GT: Record "BET FN Fashion Dimensions";
        FashionSetup_GT: Record "BET FN Fashion Setup";
}

