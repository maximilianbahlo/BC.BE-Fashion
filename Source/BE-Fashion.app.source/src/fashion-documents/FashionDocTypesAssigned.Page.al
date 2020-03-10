page 5232723 "Fashion Doc. Types Assigned"
{
    // BEDAV DAN 15.04.2014 Erstellt für FDOC
    // beterna DAN 18.05.17 #896 Vorgabe für Blättern anzeigen

    Caption = 'Fashion Document Types Assigned';
    PageType = List;
    SourceTable = "Fashion Doc. Types Assigned";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table"; "Source Table")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Attachment Type"; "Attachment Type")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Attachment Type Description"; "Attachment Type Description")
                {
                    Importance = Additional;
                }
                field(Description; Description)
                {
                }
                field("Output Sequence"; "Output Sequence")
                {
                }
                field("Set Use for Scrolling"; "Set Use for Scrolling")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

