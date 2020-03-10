page 5407857 "Freight Document Sub Archive"
{
    Caption = 'Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Freight Document Line Archive";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Type; Type)
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source Subtype"; "Source Subtype")
                {
                }
                field("Source No."; "Source No.")
                {
                }
                field("Source Type Name"; "Source Type Name")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Destination No."; "Destination No.")
                {
                }
                field("Destination Name"; "Destination Name")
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
                }
                field("Logistic Document posted"; "Logistic Document posted")
                {
                }
                field("Posted Logistic Document"; "Posted Logistic Document")
                {
                }
                field("Error by Posting"; "Error by Posting")
                {
                }
                field("Error Text"; "Error Text")
                {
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
                    FreightDocumentMgt_LC.OpenSourceDocumentArchive(Rec);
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
                    FreightDocumentMgt_LC.OpenLogisticDocumentArchive(Rec);
                end;
            }
        }
    }
}

