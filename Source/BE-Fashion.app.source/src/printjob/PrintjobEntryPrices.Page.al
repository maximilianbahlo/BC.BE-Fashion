page 5079231 "Printjob Entry Prices"
{
    Caption = 'Prices';
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Printjob Entry Prices";

    layout
    {
        area(content)
        {
            repeater(Control5079204)
            {
                ShowCaption = false;
                field("Currency Code"; "Currency Code")
                {
                }
                field("Gross Sales Price"; "Gross Sales Price")
                {
                }
                field("Label Price"; "Label Price")
                {
                }
            }
        }
    }

    actions
    {
    }
}

