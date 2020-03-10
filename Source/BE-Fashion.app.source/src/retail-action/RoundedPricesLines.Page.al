page 5079236 "Rounded Prices Lines"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Rounded Price Code";
    PageType = ListPart;
    SourceTable = "Rounded Prices Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Rounded Price Code"; "Rounded Price Code")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Price To"; "Price To")
                {
                }
                field("Price On Label"; "Price On Label")
                {
                }
            }
        }
    }

    actions
    {
    }
}

