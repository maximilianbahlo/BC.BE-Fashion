page 5079351 "Stockt. Depr.% Item C./Period"
{
    Caption = 'Stockt. Depr.% Item C./Period';
    DataCaptionFields = "No.";
    PageType = ListPart;
    SourceTable = "Stockt. Depr.% Item C./Period";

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
                field("Item Category Code"; "Item Category Code")
                {
                    Visible = false;
                }
                field("Season Age Group"; "Season Age Group")
                {
                }
                field("Depreciation %"; "Depreciation %")
                {
                    Style = Strong;
                    StyleExpr = TRUE;

                    trigger OnValidate()
                    begin
                        Depreciation37OnAfterValidate();
                    end;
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

    local procedure Depreciation37OnAfterValidate()
    begin
        CurrPage.Update();
    end;
}

