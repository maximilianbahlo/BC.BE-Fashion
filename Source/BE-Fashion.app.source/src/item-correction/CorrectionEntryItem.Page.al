page 5232556 "Correction Entry Item"
{
    Caption = 'Correction Entry Item';
    Editable = false;
    PageType = List;
    SourceTable = "Correction Entry Item";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Entry No."; "Entry No.")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Change Field"; "Change Field")
                {
                }
                field("Field Name"; "Field Name")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Lookup = false;
                }
                field("Old Value"; "Old Value")
                {
                }
                field("New Value"; "New Value")
                {
                }
                field("Change From User"; "Change From User")
                {
                }
                field("Change Date"; "Change Date")
                {
                }
                field("Change Time"; "Change Time")
                {
                }
                field("Correction Done"; "Correction Done")
                {
                }
                field("Corrcetion Done From User"; "Corrcetion Done From User")
                {
                }
                field("Corrcetion Done Date"; "Corrcetion Done Date")
                {
                }
                field("Corrcetion Done Time"; "Corrcetion Done Time")
                {
                }
            }
        }
    }

    actions
    {
    }
}

