page 5232695 "Assigned Incoterms"
{
    // beterna bsf 29.10.2018 Objekte erstellt

    Caption = 'Assigned Incoterms';
    PageType = List;
    SourceTable = "Assigned Incoterm";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Ship. Method Code"; "Ship. Method Code")
                {
                }
                field(Incoterm; Incoterm)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
    }

    actions
    {
    }
}

