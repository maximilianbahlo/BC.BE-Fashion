page 5079354 "Stockt. Depr.% Division/Period"
{
    Caption = 'Stockt. Depr.% Division/Period';
    DataCaptionFields = "No.";
    PageType = ListPart;
    SourceTable = "Stockt. Depr.% Division/Period";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    Visible = false;
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    Visible = false;
                }
                field(Division; Division)
                {
                    Visible = false;
                }
                field("Season Age Group"; "Season Age Group")
                {
                }
                field("Description Season"; "Description Season")
                {
                    Visible = false;
                }
                field("Depreciation %"; "Depreciation %")
                {
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                    BlankZero = true;
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                    BlankZero = true;
                }
                field("Depreciation Amount"; "Depreciation Amount")
                {
                    BlankZero = true;
                }
            }
        }
    }

    actions
    {
    }
}

