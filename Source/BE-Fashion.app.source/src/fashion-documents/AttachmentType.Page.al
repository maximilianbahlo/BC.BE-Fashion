page 5138705 "Attachment Type"
{
    Caption = 'Attachment Type';
    PageType = List;
    SourceTable = "Attachment Type";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ToolTip = 'Specifies a code for the attachment type.';
                }
                field(Description; Description)
                {
                    ToolTip = 'Specifies a description for the attachment type.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

