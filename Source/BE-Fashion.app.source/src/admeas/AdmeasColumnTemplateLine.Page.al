page 5138699 "Admeas. Column Template Line"
{
    Caption = 'Admeas. Column Template Line';
    PageType = List;
    SourceTable = "Admeas. Column Template Line";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field(Caption; Caption)
                {
                }
                field(Description; Description)
                {
                }
                field(Sequence; Sequence)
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
}

