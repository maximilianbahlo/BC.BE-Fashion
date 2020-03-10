page 5079352 "Stockt. Depr. Item Category"
{
    Caption = 'Stockt. Depr. Item Category';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "Stockt. Depr. Item Category";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item Category Code"; "Item Category Code")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("No."; "No.")
                {
                    Editable = false;
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                }
                field("Depreciation Amount"; "Depreciation Amount")
                {
                }
            }
            part(Control11; "Stockt. Depr.% Item C./Period")
            {
                SubPageLink = "No." = FIELD("No."),
                              "Stocktaking Date" = FIELD("Stocktaking Date"),
                              "Item Category Code" = FIELD("Item Category Code");
                SubPageView = SORTING("No.", "Stocktaking Date", "Item Category Code", "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

