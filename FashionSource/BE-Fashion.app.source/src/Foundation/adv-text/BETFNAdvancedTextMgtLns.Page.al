/// <summary>
/// [adv-text]
/// Modules: 
/// </summary>
page 5232639 "BET FN Advanced Text Mgt Lns"
{

    AutoSplitKey = true;
    Caption = 'Lines';
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "BET FN Advanced Text Mgt Ln";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field(Text; Rec.Text)
                {
                }
            }
        }
    }

    actions
    {
    }
}

