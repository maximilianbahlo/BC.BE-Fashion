/// <summary>
/// [brand]
/// Modules: 
/// </summary>
page 5232614 "BET FN Brand Picture Part"
{
    // beterna USC 05.07.17 Control Picture: ShowCation = No (#948)

    Caption = 'Brand Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Brand";

    layout
    {
        area(content)
        {
            field(Picture; Picture)
            {
                ApplicationArea = All;
                ShowCaption = false;
            }
        }
    }

    actions
    {
    }
}

