page 5407628 "BET FN Document Foo Set Prev"
{
    Caption = 'Document Footer Setup Preview';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    Extensible = true;

    SourceTable = "BET FN Document Footer Setup";

    layout
    {
        area(Content)
        {
            field(BETROPictureMS; Rec."Picture MS")
            {
                ApplicationArea = All;
                ShowCaption = false;
            }
        }
    }
}
