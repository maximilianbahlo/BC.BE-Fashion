/// <summary>
/// [pullback]
/// </summary>
page 5594102 "BET FN Pull Back Locations"
{
    Caption = 'Pull Back Locations';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back From Location";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the Name.';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the Address.';
                }
                field(City; Rec.City)
                {
                    ToolTip = 'Specifies the City.';
                }
            }
        }
    }
}

