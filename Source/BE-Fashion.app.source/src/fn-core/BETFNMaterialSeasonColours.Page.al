/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079343 "BET FN Material Season Colours"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Material Code"; "Material Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Material Code.';
                    Visible = false;
                }
                field(Season; Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Catalogues Description"; "Catalogues Description")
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

