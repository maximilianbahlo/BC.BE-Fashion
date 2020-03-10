page 5138641 "Planning Export Fieldreference"
{
    Caption = 'Planning Export Fieldreference';
    DelayedInsert = true;
    PageType = List;
    SourceTable = "Planning Export Fieldreference";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Cube Field No."; "Cube Field No.")
                {
                }
                field("Export Field No."; "Export Field No.")
                {
                }
                field("Cube Field Description"; "Cube Field Description")
                {
                    Editable = false;
                }
                field("Export Field Description"; "Export Field Description")
                {
                    Editable = false;
                }
                field("Reverse Sign"; "Reverse Sign")
                {
                }
            }
        }
    }

    actions
    {
    }
}

