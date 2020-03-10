page 5232671 "Quality Check"
{
    // beterna FD 09.03.17  - #867 Agenturverwaltung

    Caption = 'Quality Check';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "Quality Check Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079253)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; "Item No.")
                    {
                        Editable = false;
                    }
                    field("Item Description"; "Item Description")
                    {
                        Importance = Promoted;
                    }
                    field("First Shipment Date"; "First Shipment Date")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Pre Measured"; "Pre Measured")
                    {
                        Importance = Additional;
                        Visible = false;
                    }
                    field("Pre Measured by Code"; "Pre Measured by Code")
                    {
                        Importance = Additional;
                        Visible = false;
                    }
                }
                group(Control5079243)
                {
                    ShowCaption = false;
                    field("Creation Date"; "Creation Date")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Created By User"; "Created By User")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("QM Released (Yes/No)2"; "QM Released (Yes/No)")
                    {
                        Editable = false;
                        Importance = Promoted;
                        Visible = false;
                    }
                    field("Transfer Order QM Qty. Created"; "Transfer Order QM Qty. Created")
                    {
                        Editable = false;
                    }
                    field(Finished; Finished)
                    {
                        Editable = false;
                    }
                    field("Tech. Status Comment"; "Tech. Status Comment")
                    {
                    }
                    field("Quality Check Rating"; "Quality Check Rating")
                    {
                    }
                    field("Quality Check Rating Descr."; "Quality Check Rating Descr.")
                    {
                    }
                    field("Comments Exists"; "Comments Exists")
                    {
                    }
                }
            }
            part(QualityCheckSubpage; "Quality Check Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            part(Zeilenkritieren; "Ass. QualityCheckLine Crit. Su")
            {
                Caption = 'Zeilenkritieren';
                Provider = QualityCheckSubpage;
                SubPageLink = "Source Type" = CONST(5407591),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            group("Order")
            {
                Caption = 'Order';
                group(Control5079229)
                {
                    ShowCaption = false;
                    field("Order No."; "Order No.")
                    {
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Whse. Receipt No."; "Whse. Receipt No.")
                    {
                        Editable = false;
                    }
                    field("QM Location Code"; "QM Location Code")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Target Location"; "Target Location")
                    {
                        Editable = false;
                    }
                }
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Buy-from Vendor No."; "Buy-from Vendor No.")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Vendor Name"; "Vendor Name")
                    {
                        Importance = Promoted;
                    }
                    field("Agency No."; "Agency No.")
                    {
                        Editable = false;
                    }
                    field("Agency Name"; "Agency Name")
                    {
                    }
                    field("Factory No."; "Factory No.")
                    {
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Factory Name"; "Factory Name")
                    {
                        Importance = Promoted;
                    }
                }
            }
            group(Status)
            {
                Caption = 'Status';
                field("At least one piece is blocked"; "At least one piece is blocked")
                {
                    Visible = false;
                }
                field("QM Released (Yes/No)"; "QM Released (Yes/No)")
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field("QM Released Date"; "QM Released Date")
                {
                    Editable = false;
                }
                field("QM Released User"; "QM Released User")
                {
                    Editable = false;
                }
                field("Finishing Date"; "Finishing Date")
                {
                    Editable = false;
                }
                field("Finishing Time"; "Finishing Time")
                {
                    Editable = false;
                }
                field("Finished by User"; "Finished by User")
                {
                    Editable = false;
                }
                field(Finished2; Finished)
                {
                    Editable = false;
                }
                field("Total Qty. Received"; "Total Qty. Received")
                {
                }
                field("Quality Check Qty."; "Quality Check Qty.")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "Item Picture Part")
            {
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Artikelfarben; "Model Assigned Colours FactBox")
            {
                Caption = 'Artikelfarben';
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            part(Control5079261; "Ass. Washing Labels FactBox")
            {
                Editable = false;
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
            }
            systempart(Control5079200; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Co&mments")
            {
                Caption = 'Co&mments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Quality Check Comments";
                RunPageLink = "No." = FIELD("No."),
                              "Document Line No." = CONST(0);
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseShipment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
                    ReleaseQualityCheckQst: Label 'Do you really want to release quality check %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(ReleaseQualityCheckQst, false, "No.") then
                        WhseReceiptQualityMgt_LC.ReleaseQualityCheckDocument(Rec);
                end;
            }
            action(Finish)
            {
                Caption = 'Finish QS';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
                    FinishQualityControlQst: Label 'Do you really want to finish Quality Control %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(FinishQualityControlQst, false, "No.") then
                        WhseReceiptQualityMgt_LC.FinishQualityCheckDocument(Rec);
                end;
            }
            action(ResetStatus)
            {
                Caption = 'Reset Status';
                Image = ResetStatus;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
                begin
                    Validate(Finished, false);
                    Modify();

                    Clear(WhseReceiptQualityMgt_LC);
                    WhseReceiptQualityMgt_LC.ResetQualityCheckDocument(Rec);

                    CurrPage.Update(false);
                end;
            }
            group(Umlagerung)
            {
                action("Transfer Outstanding Qty (QM)")
                {
                    Caption = 'Transfer Outstanding Qty (QM)';
                    Ellipsis = true;
                    Image = TransferOrder;

                    trigger OnAction()
                    var
                        WhseReceiptQualityMgt_LC: Codeunit "Whse. Receipt Quality Mgt.";
                    begin
                        Clear(WhseReceiptQualityMgt_LC);
                        WhseReceiptQualityMgt_LC.CallCreateTransferOrderFromQC(Rec);
                    end;
                }
            }
        }
        area(navigation)
        {
            action("&External Documents")
            {
                Caption = '&External Documents';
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
            action("Value Entries")
            {
                Caption = 'Value Entries';
                Image = History;
                RunObject = Page "Value Entries";
                RunPageLink = "Document No." = FIELD("No.");
            }
            action("Model Card")
            {
                Caption = 'Model Card';
                Image = Item;
                RunObject = Page "Model Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    Image = TransferOrder;
                    RunObject = Page "Transfer Orders";
                    RunPageLink = "Source Type" = CONST(5407591),
                                  "Source No." = FIELD("No.");
                }
                action("S&hipments")
                {
                    Caption = 'S&hipments';
                    Image = Shipment;
                    RunObject = Page "Posted Transfer Shipments";
                    RunPageLink = "Source Type" = CONST(5407591),
                                  "Source No." = FIELD("No.");
                }
                action("Re&ceipts")
                {
                    Caption = 'Re&ceipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Transfer Receipts";
                    RunPageLink = "Source Type" = CONST(5407591),
                                  "Source No." = FIELD("No.");
                }
                action("Posted Whse. Receipt")
                {
                    Caption = 'Posted Whse. Receipt';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    RunPageLink = "No." = FIELD("Posted Whse. Receipt No.");
                }
            }
        }
        area(reporting)
        {
            action(QSReport)
            {
                Caption = 'QS Report';
                Image = PrintReport;

                trigger OnAction()
                var
                    QualityCheckLine_LT: Record "Quality Check Line";
                    QualityCheckReport_LR: Report "Quality Check Report";
                begin
                    QualityCheckLine_LT.Reset();
                    QualityCheckLine_LT.SetRange("Document No.", "No.");
                    Clear(QualityCheckReport_LR);
                    QualityCheckReport_LR.SetTableView(QualityCheckLine_LT);
                    QualityCheckReport_LR.RunModal();
                end;
            }
        }
    }
}

