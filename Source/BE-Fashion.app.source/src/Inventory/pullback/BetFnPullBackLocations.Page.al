/// <summary>
/// [pullback]
/// </summary>
page 5594102 "BET FN Pull Back Locations"
{
    Caption = 'Pull Back Locations';
    PageType = ListPart;
    SourceTable = "BET FN Pull Back From Location";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(FromLocationCode; Rec."From Location Code")
                {
                }
                field(Name; Rec.Name)
                {
                }
                field(Address; Rec.Address)
                {
                }
                field(City; Rec.City)
                {
                }
            }
        }
    }
}

