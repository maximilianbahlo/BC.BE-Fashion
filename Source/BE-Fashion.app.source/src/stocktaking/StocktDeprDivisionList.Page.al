page 5079356 "Stockt. Depr. Division List"
{
    Caption = 'Stockt. Depr. Division';
    CardPageID = "Stockt. Depr. Division";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Depr. Division";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                }
                field(Description; Description)
                {
                }
                field(Division; Division)
                {
                }
                field("Comparison Stocktaking"; "Comparison Stocktaking")
                {
                }
            }
        }
    }

    actions
    {
    }
}

