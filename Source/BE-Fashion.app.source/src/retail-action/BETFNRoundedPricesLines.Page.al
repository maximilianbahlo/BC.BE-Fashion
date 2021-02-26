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

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Rounded Price Code"; Rec."Rounded Price Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Rounded Price Code.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Price To"; Rec."Price To")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Price To.';
                }
                field("Price On Label"; Rec."Price On Label")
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

