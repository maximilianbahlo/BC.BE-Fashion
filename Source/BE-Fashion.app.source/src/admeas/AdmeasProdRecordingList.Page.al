page 5407794 "Admeas. Prod. Recording List"
{
    Caption = 'Admeas. Prod. Recording List';
    CardPageID = "Admeas. Prod. Recording";
    Editable = false;
    PageType = List;
    SourceTable = "Admeas. Prod. Recording Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Admeas. Prod. Dev. Doc. No."; "Admeas. Prod. Dev. Doc. No.")
                {
                }
                field("Recording No."; "Recording No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field("Sample Type"; "Sample Type")
                {
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079211; Links)
            {
            }
            systempart(Control5079210; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

