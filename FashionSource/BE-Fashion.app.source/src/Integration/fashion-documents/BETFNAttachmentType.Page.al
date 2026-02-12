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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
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