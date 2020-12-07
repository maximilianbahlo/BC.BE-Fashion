/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5232723 "BET FN Fashion Doc Typ Assgd"
{

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Fashion Document Assigned Attachment Types';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Typ Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table"; "Source Table")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the source table id where the fashion documents are assigned to.';
                }
                field("Attachment Type"; "Attachment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type that is assigned to the source table.';
                }
                field("Attachment Type Description"; "Attachment Type Description")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the description of the attachment type.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
                }
                field("Output Sequence"; "Output Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
                }
                field("Set Use for Factbox Scrolling"; "Set Use for Factbox Scrolling")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
                }
                field("Create thumbnail"; "Create thumbnail")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a thumbnail is created for external files. The thumbnail is used in images and factboxes. This is suggested for all images.';
                }

            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
    }
}

