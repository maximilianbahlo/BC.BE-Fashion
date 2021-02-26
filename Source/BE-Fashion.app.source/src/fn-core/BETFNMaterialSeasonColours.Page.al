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

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Material Code"; Rec."Material Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material Code.';
                    Visible = false;
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Catalogues Description"; Rec."Catalogues Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Catalogue Description.';
                }
            }
        }
    }

    actions
    {
    }
}

