/// <summary>
/// This page lists the fashion attachment types.
/// 
/// Modules: [fashion-documents]
/// </summary>
page 5138705 "BET FN Attachment Type"
{
    ApplicationArea = All;
    Caption = 'External Document Attachment Types';
    PageType = List;
    SourceTable = "BET FN Attachment Type";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies a code for the attachment type.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description for the attachment type.';
                }
            }
        }
        area(FactBoxes)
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