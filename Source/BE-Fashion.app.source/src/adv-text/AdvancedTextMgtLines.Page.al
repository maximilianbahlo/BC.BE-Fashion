/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232639 "Advanced Text Mgt. Lines"
{
    // BEDAV TJ 20.06.13 Weiterentwicklung Textbausteine NAV-Standard

    AutoSplitKey = true;
    Caption = 'Lines';
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "Advanced Text Mgt. Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Text; Text)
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

