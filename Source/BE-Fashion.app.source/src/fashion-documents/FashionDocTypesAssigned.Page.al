page 5232723 "Fashion Doc. Types Assigned"
{

    Caption = 'Fashion Document Assigned Attachment Types';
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
                    ToolTip = 'Specifies the source table id where the fashion documents are assigned to.';
                }
                field("Attachment Type"; "Attachment Type")
                {
                    ToolTip = 'Specifies the attachment type that is assigned to the source table.';
                }
                field("Attachment Type Description"; "Attachment Type Description")
                {
                    Importance = Additional;
                    ToolTip = 'Specifies the description of the attachment type.';
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
                }
                field("Output Sequence"; "Output Sequence")
                {
                    ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
                }
                field("Set Use for Factbox Scrolling"; "Set Use for Factbox Scrolling")
                {
                    ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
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

