page 5407560 "Table Translations"
{
    // BE.Commerce

    Caption = 'Table Translations';
    PageType = List;
    SourceTable = "Table Translation";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Language Code"; "Language Code")
                {
                }
                field(Text; Text)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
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

