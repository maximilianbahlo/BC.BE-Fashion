/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407597 "BET FN WS Country Regions"
{
    // [be-commerce]

    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                    Editable = false;
                }
                field(Name; Name)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Name.';
                    Editable = false;
                }
                field("EU Country/Region Code"; "EU Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EU Country/Region Code.';
                    Editable = false;
                }
                field("ISO Code"; "ISO Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the ISO Code.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

