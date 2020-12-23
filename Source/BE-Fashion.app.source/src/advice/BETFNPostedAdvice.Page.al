/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232560 "BET FN Posted Advice"
{
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Posted Advice';
    DeleteAllowed = false;
    Editable = false;
    PageType = Document;
    SourceTable = "BET FN Posted Advice Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; "Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Vendor Shipment No."; "Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; "Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Expected Receipt Date"; "Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field("Automatically created"; "Automatically created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is created automatically.';
                    Editable = false;
                }
                field("Target Location Code"; "Target Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Location Code.';
                }
                field("Purchaser Code"; "Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; "Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; "First Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Order No.';
                    Editable = false;
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Container Type"; "Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                }
                field("Transport Method"; "Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; "Transport Method Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; "Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; "Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; "Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; "Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; "Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; "Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; "No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; "Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; "Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; "Customs Registration No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customs Registration No.';
                }
            }
            part(SubLines; "BET FN Posted Advice Lns Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field(Finished; Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; "Finished from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; "Finished at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; "Finished at Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; "Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; "Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field(Canceled; Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the advice is canceled.';
                    Editable = false;
                }
                field("Cancel Date"; "Cancel Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Date.';
                    Editable = false;
                }
                field("Canceled by"; "Canceled by")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the cancelling user.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = '&Navigate';
                    Tooltip = '&Navigate';
                    Image = Navigate;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                    begin
                        AdviceMgt_LC.Navigate("Posting Date", "No.");
                    end;
                }
                action(ExtDocs)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'External Documents';
                    Image = ExternalDocument;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
            }
        }
    }
}

