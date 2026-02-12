/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079343 "BET FN Material Season Colours"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Material Season Colours';
    DataCaptionFields = "Material Code";
    PageType = List;
    SourceTable = "BET FN Material Season Colours";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Material Code"; Rec."Material Code")
                {
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Catalogues Description"; Rec."Catalogues Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

