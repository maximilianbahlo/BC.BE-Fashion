page 5079322 "Printjob Item"
{
    Caption = 'Printjob Item';
    DataCaptionFields = "Document No.", "Item No.";
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    PageType = ListPart;
    RefreshOnActivate = true;
    SourceTable = "Printjob Item";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    Editable = false;
                }
                field("No. of Labels"; "No. of Labels")
                {
                    Editable = false;
                }
                field("Yet To Print"; "Yet To Print")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field(Done; Done)
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

