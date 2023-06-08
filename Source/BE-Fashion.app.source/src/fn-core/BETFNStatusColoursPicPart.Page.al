/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5407580 "BET FN Status Colours Pic Part"
{
    Caption = 'Status Colours Picture';
    DeleteAllowed = false;
    InsertAllowed = false;
    LinksAllowed = false;
    PageType = CardPart;
    SourceTable = "BET FN Status Colours";

    layout
    {
        area(content)
        {
            field(Picture; Rec."Picture (Media)")
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the picture.';
            }
        }
    }
}