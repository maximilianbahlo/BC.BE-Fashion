/// <summary>
/// [pullback]
/// </summary>
page 5594102 "BET FN Pull Back Locations"
{
    Caption = 'Pull Back Locations';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back From Location";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                    ApplicationArea = All;
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                    ApplicationArea = All;
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the Address.';
                    ApplicationArea = All;
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the City.';
                    ApplicationArea = All;
                }
            }
        }
    }
}

