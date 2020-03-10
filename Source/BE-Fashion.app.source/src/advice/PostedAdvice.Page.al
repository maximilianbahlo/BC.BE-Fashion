page 5232560 "Posted Advice"
{
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)

    Caption = 'Posted Advice';
    DeleteAllowed = false;
    Editable = false;
    PageType = Document;
    SourceTable = "Posted Advice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                }
                field("Automatically created"; "Automatically created")
                {
                    Editable = false;
                }
                field("Target Location Code"; "Target Location Code")
                {
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                }
                field("Purchaser Name"; "Purchaser Name")
                {
                }
                field("First Order No."; "First Order No.")
                {
                    Editable = false;
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Container Type"; "Container Type")
                {
                }
                field("Transport Method"; "Transport Method")
                {
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                }
                field("Transport Reference"; "Transport Reference")
                {
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; "Port of Departure")
                {
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                }
                field("Container No."; "Container No.")
                {
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                }
                field("Type of shipment"; "Type of shipment")
                {
                }
                field("Unit Volume"; "Unit Volume")
                {
                }
                field(Weight; Weight)
                {
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                }
            }
            part(SubLines; "Posted Advice Lines Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field(Finished; Finished)
                {
                }
                field("Finished from User"; "Finished from User")
                {
                }
                field("Finished at Date"; "Finished at Date")
                {
                }
                field("Finished at Time"; "Finished at Time")
                {
                }
                field("Quantity Received"; "Quantity Received")
                {
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
                }
                field(Canceled; Canceled)
                {
                    Editable = false;
                }
                field("Cancel Date"; "Cancel Date")
                {
                    Editable = false;
                }
                field("Canceled by"; "Canceled by")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Posted Advice")
            {
                Caption = 'Posted Advice';
                action("&Navigate")
                {
                    Caption = '&Navigate';
                    Image = Navigate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "Advice Mgt.";
                    begin
                        AdviceMgt_LC.Navigate("Posting Date", "No.");
                    end;
                }
                action(ExtDocs)
                {
                    Caption = 'External Documents';
                    Image = ExternalDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "Fashion Document Mgt.";
                        RecordRef_LRR: RecordRef;
                    begin
                        // Fashion FDOC ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...Fashion FDOC
                    end;
                }
            }
        }
    }
}

