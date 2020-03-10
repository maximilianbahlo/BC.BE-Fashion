page 5407597 "Webshop Country/Regions"
{
    // BE.Commerce

    Caption = 'Webshop Country/Regions';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Country/Region";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                    Editable = false;
                }
                field(Name; Name)
                {
                    Editable = false;
                }
                field("EU Country/Region Code"; "EU Country/Region Code")
                {
                    Editable = false;
                }
                field("ISO Code"; "ISO Code")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
            }
            systempart(Control5079201; Links)
            {
            }
        }
    }

    actions
    {
    }
}

