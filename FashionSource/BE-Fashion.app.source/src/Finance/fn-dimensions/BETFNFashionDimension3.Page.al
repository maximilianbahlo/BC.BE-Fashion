/// <summary>
/// [fn-dimensions]
/// Modules: 
/// </summary>
page 5079379 "BET FN Fashion Dimension 3"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Dimension 3';
    PageType = List;
    SourceTable = "BET FN Fashion Dimension 3";
    AdditionalSearchTerms = 'Fashion Property 3';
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
        if FashionSetup_GT.FDim3 <> '' then begin
            FashionDim_GT.Get(FashionSetup_GT.FDim3);
            if FashionDim_GT.Name <> '' then
                CurrPage.Caption(FashionDim_GT.Name)
            else
                CurrPage.Caption(FashionSetup_GT.FDim3);
        end;
    end;

    var
        FashionDim_GT: Record "BET FN Fashion Dimensions";
        FashionSetup_GT: Record "BET FN Fashion Setup";
}

