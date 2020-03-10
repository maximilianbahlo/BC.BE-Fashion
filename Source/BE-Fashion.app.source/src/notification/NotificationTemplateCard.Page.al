page 5407546 "Notification Template Card"
{
    // BEDAV SF 16.02.16 PArt NOT Text Link auf Notification gesetzt

    Caption = 'Notification Template View';
    PageType = Card;
    SourceTable = "Notification Template Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Receipents"; "No. of Receipents")
                {
                    Importance = Additional;
                }
            }
            group("Informations assigned")
            {
                Caption = 'Informations assigned';
                part(Receiver; "Not. Temp. Receip. assigned")
                {
                    Caption = 'Receiver';
                    SubPageLink = "Notification Template Code" = FIELD(Code);
                    SubPageView = SORTING("Notification Template Code", "Line No.");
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
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
            }
        }
    }
}

