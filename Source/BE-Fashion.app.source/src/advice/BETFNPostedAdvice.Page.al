/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5232560 "BET FN Posted Advice"
{
    // BEDAV USC 22.09.15 - PageProperty "DeleteAllowed" auf "No" gesetzt (Sharepoint FehlerID 530)

    Caption = 'Posted Advice';
    DeleteAllowed = false;
    Editable = false;
    PageType = Document;
    SourceTable = "BET FN Posted Advice Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Shipment No.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
                }
                field("Automatically created"; Rec."Automatically created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is created automatically.';
                    Editable = false;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Target Location Code.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; Rec."First Order No.")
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
                field("Container Type"; Rec."Container Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container Type.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec.Weight)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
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
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; Rec."Finished from User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the missing quantity.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the advice is canceled.';
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Date.';
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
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

                    trigger OnAction()
                    var
                        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
                    begin
                        AdviceMgt_LC.Navigate(Rec."Posting Date", Rec."No.");
                    end;
                }
                action(BETFNExtDocs)
                {
                    ApplicationArea = All;
                    Caption = 'External Documents';
                    Tooltip = 'Open the list of attached external documents.';
                    Image = ExternalDocument;

                    trigger OnAction()
                    var
                        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                        RecordRef_LRR: RecordRef;
                    begin
                        // [fashion-documents] ...
                        RecordRef_LRR.GetTable(Rec);
                        FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                        // ...[fashion-documents]
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
            }
        }
    }
}

