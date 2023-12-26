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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ToolTip = 'Specifies the Buy-from Vendor Name.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                    ToolTip = 'Specifies the Vendor Shipment No.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ToolTip = 'Specifies the Expected Receipt Date.';
                }
                field("Automatically created"; Rec."Automatically created")
                {
                    ToolTip = 'Specifies if document is created automatically.';
                    Editable = false;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                    ToolTip = 'Specifies the Target Location Code.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the Purchaser Code.';
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                    ToolTip = 'Specifies the Purchaser Name.';
                }
                field("First Order No."; Rec."First Order No.")
                {
                    ToolTip = 'Specifies the First Order No.';
                    Editable = false;
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Container Type"; Rec."Container Type")
                {
                    ToolTip = 'Specifies the Container Type.';
                }
                field("Transport Method"; Rec."Transport Method")
                {
                    ToolTip = 'Specifies the Transport Method.';
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                    ToolTip = 'Specifies the Description of the Transport Method.';
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                    ToolTip = 'Specifies the Transport Reference.';
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                    ToolTip = 'Specifies the "Est. Time of Departure ETD".';
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                    ToolTip = 'Specifies the Port of Departure.';
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                    ToolTip = 'Specifies the "Estimated Time of Arrival ETA".';
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                    ToolTip = 'Specifies the Port of Arrival.';
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                    ToolTip = 'Specifies the Bill of Lading No.';
                }
                field("Container No."; Rec."Container No.")
                {
                    ToolTip = 'Specifies the Container No.';
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                    ToolTip = 'Specifies the number of Boxes.';
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                    ToolTip = 'Specifies the Type of shipment.';
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                    ToolTip = 'Specifies the Unit Volume.';
                }
                field(Weight; Rec.Weight)
                {
                    ToolTip = 'Specifies the Weight.';
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
                    ToolTip = 'Specifies the Customs Registration No.';
                }
            }
            part(SubLines; "BET FN Posted Advice Lns Subp")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group(Information)
            {
                Caption = 'Information';
                Editable = false;
                field(Finished; Rec.Finished)
                {
                    ToolTip = 'Specifies if the process is finished.';
                }
                field("Finished from User"; Rec."Finished from User")
                {
                    ToolTip = 'Specifies the finishing user.';
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                    ToolTip = 'Specifies the finishing date.';
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                    ToolTip = 'Specifies the finishing time.';
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                    ToolTip = 'Specifies the received quantity.';
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                    ToolTip = 'Specifies the missing quantity.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if the advice is canceled.';
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ToolTip = 'Specifies the Cancel Date.';
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
                {
                    ToolTip = 'Specifies the cancelling user.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Navigation)
        {
            group("Posted Advice")
            {
                Caption = 'Posted Advice';
                action("&Navigate")
                {
                    Caption = 'Navigate';
                    ToolTip = 'Navigate';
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
                    Caption = 'External Documents';
                    ToolTip = 'Open the list of attached external documents.';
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

