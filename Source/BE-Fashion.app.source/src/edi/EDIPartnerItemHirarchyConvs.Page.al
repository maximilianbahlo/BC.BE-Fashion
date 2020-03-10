page 5407773 "EDI Partner ItemHirarchy Convs"
{
    // BEDAV BL 10.03.2016 : erstellt

    Caption = 'EDI Partner Item Hierarchy Conversions';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "EDI Partner Item Hirarchy Conv";

    layout
    {
        area(content)
        {
            repeater(Control5079201)
            {
                ShowCaption = false;
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Allocation Type"; "Allocation Type")
                {
                }
                field("Allocation No."; "Allocation No.")
                {
                }
                field("EDI Partner Waregroup"; "EDI Partner Waregroup")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079207; Notes)
            {
                Visible = false;
            }
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

