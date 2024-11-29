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
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Vendor Shipment No."; Rec."Vendor Shipment No.")
                {
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                }
                field("Automatically created"; Rec."Automatically created")
                {
                    Editable = false;
                }
                field("Target Location Code"; Rec."Target Location Code")
                {
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                }
                field("Purchaser Name"; Rec."Purchaser Name")
                {
                }
                field("First Order No."; Rec."First Order No.")
                {
                    Editable = false;
                }
            }
            group("Advice Information")
            {
                Caption = 'Advice Information';
                Editable = false;
                field("Container Type"; Rec."Container Type")
                {
                }
                field("Transport Method"; Rec."Transport Method")
                {
                }
                field("Transport Method Desc."; Rec."Transport Method Desc.")
                {
                }
                field("Transport Reference"; Rec."Transport Reference")
                {
                }
                field("Est. Time of Departure ETD"; Rec."Est. Time of Departure ETD")
                {
                }
                field("Port of Departure"; Rec."Port of Departure")
                {
                }
                field("Estimated Time of Arrival ETA"; Rec."Estimated Time of Arrival ETA")
                {
                }
                field("Port of Arrival"; Rec."Port of Arrival")
                {
                }
                field("Bill of Lading No."; Rec."Bill of Lading No.")
                {
                }
                field("Container No."; Rec."Container No.")
                {
                }
                field("No. of Boxes"; Rec."No. of Boxes")
                {
                }
                field("Type of shipment"; Rec."Type of shipment")
                {
                }
                field("Unit Volume"; Rec."Unit Volume")
                {
                }
                field(Weight; Rec.Weight)
                {
                }
                field("Customs Registration No."; Rec."Customs Registration No.")
                {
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
                }
                field("Finished from User"; Rec."Finished from User")
                {
                }
                field("Finished at Date"; Rec."Finished at Date")
                {
                }
                field("Finished at Time"; Rec."Finished at Time")
                {
                }
                field("Quantity Received"; Rec."Quantity Received")
                {
                }
                field("Missing Qty. in Adv.Finished"; Rec."Missing Qty. in Adv.Finished")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                    Editable = false;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    Editable = false;
                }
                field("Canceled by"; Rec."Canceled by")
                {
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

