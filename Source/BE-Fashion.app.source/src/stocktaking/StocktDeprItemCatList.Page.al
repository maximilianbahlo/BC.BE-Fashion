page 5079357 "Stockt. Depr. Item Cat. List"
{
    Caption = 'Stockt. Depr. Item Category';
    CardPageID = "Stockt. Depr. Item Category";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    SourceTable = "Stockt. Depr. Item Category";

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
                field("Item Category Code"; "Item Category Code")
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

