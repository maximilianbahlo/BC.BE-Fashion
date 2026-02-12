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
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            field(Picture; Rec."Picture (Media)")
            {
                ShowCaption = false;
                ToolTip = 'Specifies the picture.';
            }
        }
    }
}