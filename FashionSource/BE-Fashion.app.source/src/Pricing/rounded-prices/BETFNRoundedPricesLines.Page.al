/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079236 "BET FN Rounded Prices Lines"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Rounded Price Code";
    PageType = ListPart;
    SourceTable = "BET FN Rounded Prices Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Price To"; Rec."Price To")
                {
                }
                field("Price On Label"; Rec."Price On Label")
                {
                }
            }
        }
    }

    actions
    {
    }
}

