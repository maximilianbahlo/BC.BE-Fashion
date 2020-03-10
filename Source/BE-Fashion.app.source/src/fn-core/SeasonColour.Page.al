page 5232535 "Season Colour"
{
    Caption = 'Season Colour';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Season Colour";

    layout
    {
        area(content)
        {
            repeater(Control1119402000)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Season Code"; "Season Code")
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
                Visible = true;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

