page 5079333 "Freight Document Sub"
{
    Caption = 'Lines';
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Freight Document Line";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                Editable = false;
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Type; Type)
                {
                }
                field("Source Type Name"; "Source Type Name")
                {
                }
                field("Source Type"; "Source Type")
                {
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                }
                field("Destination No."; "Destination No.")
                {
                }
                field("Destination Name"; "Destination Name")
                {
                }
                field(Weight; Weight)
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Shipment Date"; "Shipment Date")
                {
                }
                field("Logistic Document"; "Logistic Document")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open Source Document")
            {
                Caption = 'Open Source Document';
                Image = OpenWorksheet;
                Promoted = true;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "Freight Document Mgt.";
                begin
                    FreightDocumentMgt_LC.OpenSourceDocument(Rec);
                end;
            }
            action("Open Logistic Document")
            {
                Caption = 'Open Logistic Document';
                Image = OpenJournal;
                Promoted = true;

                trigger OnAction()
                var
                    FreightDocumentMgt_LC: Codeunit "Freight Document Mgt.";
                begin
                    FreightDocumentMgt_LC.OpenLogisticDocument(Rec);
                end;
            }
        }
    }
}

