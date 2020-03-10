page 5079343 "Material Season Colours"
{
    Caption = 'Material Season Colours';
    DataCaptionFields = "Material Code";
    PageType = List;
    SourceTable = "Material Season Colours";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Material Code"; "Material Code")
                {
                    Visible = false;
                }
                field(Season; Season)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Catalogues Description"; "Catalogues Description")
                {
                }
            }
        }
    }

    actions
    {
    }
}

