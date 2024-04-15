page 5407628 "BET FN Document Foo Set Prev"
{
    Caption = 'Document Footer Setup Preview';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;

    SourceTable = "BET FN Document Footer Setup";

    layout
    {
        area(content)
        {
            field(BETROPictureMS; Rec."Picture MS")
            {
                ApplicationArea = All;
                ShowCaption = false;
                ToolTip = 'Specifies the media preview.';
            }
        }
    }
}
