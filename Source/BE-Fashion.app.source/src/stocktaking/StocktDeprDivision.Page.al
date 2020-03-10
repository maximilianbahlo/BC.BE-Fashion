page 5079355 "Stockt. Depr. Division"
{
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "Stockt. Depr. Division";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field(Division; Division)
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
                field(Description; Description)
                {
                    Caption = 'Description';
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
            part(Control7; "Stockt. Depr.% Division/Period")
            {
                SubPageLink = "No." = FIELD("No."),
                              "Stocktaking Date" = FIELD("Stocktaking Date"),
                              Division = FIELD(Division);
                SubPageView = SORTING("No.", "Stocktaking Date", Division, "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

