/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232639 "BET FN Advanced Text Mgt Lns"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard

    AutoSplitKey = true;
    Caption = 'Lines';
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN Advanced Text Mgt Ln";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Text; Rec.Text)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Text.';
                }
            }
        }
    }

    actions
    {
    }
}

