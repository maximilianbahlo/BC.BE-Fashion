page 5232647 "Process Chain"
{
    Caption = 'Process Chain';
    DataCaptionExpression = ProcessChainLbl;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Process Chain Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                group(Control1117300009)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Importance = Promoted;
                    }
                    field("Item No."; "Item No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Assigned Order No."; "Assigned Order No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                }
                group(Control1117300010)
                {
                    ShowCaption = false;
                    field("Procedure Template PDM"; "Procedure Template PDM")
                    {
                        Importance = Promoted;
                    }
                    field("Procedure Template Shipment"; "Procedure Template Shipment")
                    {
                        Importance = Promoted;
                    }
                }
            }
            part(Control1117300008; "Process Chain Subpage")
            {
                SubPageLink = "Process Chain No." = FIELD("No.");
                SubPageView = SORTING("Process Chain No.", "Item No.", "Line No.");
            }
        }
    }

    actions
    {
    }

    var
        ProcessChainLbl: Label 'Process Chain';
}

