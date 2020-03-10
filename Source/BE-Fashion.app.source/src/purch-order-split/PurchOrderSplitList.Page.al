page 5407538 "Purch. Order Split List"
{
    // HB HW 26.06.14 Übernahme aus ML

    Caption = 'Order Split List';
    CardPageID = "Purch. Order Split Card";
    DataCaptionFields = "No.", Description;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Purch. Order Split Header";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Source Document No."; "Source Document No.")
                {
                    Editable = false;
                }
                field("Destination Document No."; "Destination Document No.")
                {
                    Editable = false;
                }
                field(Finished; Finished)
                {
                }
            }
        }
    }

    actions
    {
    }
}

