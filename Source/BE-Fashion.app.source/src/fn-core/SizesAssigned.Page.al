page 5079208 "Sizes Assigned"
{
    Caption = 'Sizes Assigned';
    DataCaptionFields = "Size Run";
    PageType = List;
    SourceTable = "Sizes Assigned";
    SourceTableView = SORTING("Size Run", Sequence, Size);

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Size Run"; "Size Run")
                {
                    Visible = false;
                }
                field(Size; Size)
                {
                }
                field("Print Size"; "Print Size")
                {
                    Visible = false;
                }
                field(Sequence; Sequence)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1117300000; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

