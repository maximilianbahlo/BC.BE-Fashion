#if ONPREM
/// <summary>
/// [fashion-documents]
/// Modules: 
/// </summary>
page 5232723 "BET FN Fashion Doc Typ Assgd"
{

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Fashion Document Assigned Attachment Types';
    PageType = List;
    SourceTable = "BET FN Fashion Doc Typ Assgd";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Source Table"; Rec."Source Table")
                {
                    ApplicationArea = All;
                    Editable = false;
                    Visible = false;
                    ToolTip = 'Specifies the source table id where the fashion documents are assigned to.';
                }
                field("Attachment Type"; Rec."Attachment Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the attachment type that is assigned to the source table.';
                }
                field("Attachment Type Description"; Rec."Attachment Type Description")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                    ToolTip = 'Specifies the description of the attachment type.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description. Can be used for additional description of the assignment.';
                }
                field("Storage Type"; Rec."Storage Type")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the storage type of the file.';
                }
                field("Output Sequence"; Rec."Output Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the output sequence of the attached files, e.g. on reports.';
                }
                field("Set Use for Factbox Scrolling"; Rec."Set Use for Factbox Scrolling")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the use for factbox scrolling is set by default for this attachment type.';
                }
                field("Create thumbnail"; Rec."Create thumbnail")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if a thumbnail is created for external files. The thumbnail is used in images and factboxes. This is suggested for all images.';
                }
                field("HTTP Request BasicAuth"; Rec."Basic Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if basic authorization is used for the http request.';
                }
                field("HTTP Request User"; Rec."HTTP Request User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                }
                field("HTTP Request Password"; Rec."HTTP Request Password")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that is called for the http request (BasicAuth).';
                    ExtendedDatatype = Masked;
                }
                field("Default Windows Auth"; Rec."Default Windows Auth")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the HttpClient credentials to use the default network credentials for Windows authentication.';
                }
                field("Timeout"; Rec."Timeout")
                {
                    ApplicationArea = All;
                    Tooltip = 'Sets the duration in milliseconds to wait before the request times out.';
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
#endif