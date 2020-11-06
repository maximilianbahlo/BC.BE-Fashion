/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounded Price Code.';
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Price To"; "Price To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price To.';
                }
                field("Price On Label"; "Price On Label")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price On Label.';
                }
            }
        }
    }

    actions
    {
    }
}

