/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5232723 "BET FN Fashion Doc Typ Assgd"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'External Document Assigned Attachment Types';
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
                    ToolTip = 'Specifies the source table id where the external documents are assigned to.';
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
                field("Basic Auth"; Rec."Basic Auth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if basic authorization is used for the http request.';
                }
                field("HTTP Request User"; Rec."HTTP Request User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user that is called for the http request (BasicAuth).';
                }
#if ONPREM
                field("HTTP Request Password"; Rec."HTTP Request Password")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the user that is called for the http request (BasicAuth).';
                    ExtendedDatatype = Masked;
                }
                field("Default Windows Auth"; Rec."Default Windows Auth")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the HttpClient credentials to use the default network credentials for Windows authentication.';
                }
#endif
                field(Timeout; Rec.Timeout)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the duration in milliseconds to wait before the request times out.';
                }
#if ONPREM
                field("Local Network Share Base Path"; Rec."Local Network Share Base Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the path to the local network share. This directory will be used to store the attached files.';
                }
#endif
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