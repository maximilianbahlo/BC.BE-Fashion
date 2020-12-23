/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232671 "BET FN Quality Check"
{
    // beterna FD 09.03.17  - #867 Agenturverwaltung

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Quality Check';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Quality Check Header";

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; "Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Item Description"; "Item Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Importance = Promoted;
                    }
                    field("First Shipment Date"; "First Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the First Shipment Date.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Pre Measured"; "Pre Measured")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Pre Measured.';
                        Importance = Additional;
                        Visible = false;
                    }
                    field("Pre Measured by Code"; "Pre Measured by Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Pre Measured by Code.';
                        Importance = Additional;
                        Visible = false;
                    }
                }
                group(Control5079243)
                {
                    ShowCaption = false;
                    field("Creation Date"; "Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Creation Time"; "Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Created By User"; "Created By User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating User.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("QM Released (Yes/No)2"; "QM Released (Yes/No)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if QM Released (Yes/No).';
                        Editable = false;
                        Importance = Promoted;
                        Visible = false;
                    }
                    field("Transfer Order QM Qty. Created"; "Transfer Order QM Qty. Created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Transfer Order for the QM-Quantity was created.';
                        Editable = false;
                    }
                    field(Finished; Finished)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the process is finished.';
                        Editable = false;
                    }
                    field("Tech. Status Comment"; "Tech. Status Comment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Comment.';
                    }
                    field("Quality Check Rating"; "Quality Check Rating")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quality Check Rating.';
                    }
                    field("Quality Check Rating Descr."; "Quality Check Rating Descr.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quality Check Rating Description.';
                    }
                    field("Comments Exists"; "Comments Exists")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if comments exist.';
                    }
                }
            }
            part(QualityCheckSubpage; "BET FN Quality Check Subpage")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = FIELD("No.");
            }
            part(Zeilenkritieren; "BET FN Assgd Qlty Chk Ln Crit")
            {
                ApplicationArea = All;
                Caption = 'Zeilenkritieren';
                Provider = QualityCheckSubpage;
                SubPageLink = "Source Type" = CONST(5407591),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            group("Order")
            {
                Caption = 'Purchase Order';
                group(Control5079229)
                {
                    ShowCaption = false;
                    field("Order No."; "Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchase Order No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Whse. Receipt No."; "Whse. Receipt No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Whse. Receipt No.';
                        Editable = false;
                    }
                    field("QM Location Code"; "QM Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the QM Location Code.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Target Location"; "Target Location")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Target Location.';
                        Editable = false;
                    }
                }
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Buy-from Vendor No."; "Buy-from Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Buy-from Vendor No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Vendor Name"; "Vendor Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Name.';
                        Importance = Promoted;
                    }
                    field("Agency No."; "Agency No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency No.';
                        Editable = false;
                    }
                    field("Agency Name"; "Agency Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Name.';
                    }
                    field("Factory No."; "Factory No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Factory No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Factory Name"; "Factory Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Factory Name.';
                        Importance = Promoted;
                    }
                }
            }
            group(Status)
            {
                Caption = 'Status';
                field("At least one piece is blocked"; "At least one piece is blocked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if at least one item is blocked.';
                    Visible = false;
                }
                field("QM Released (Yes/No)"; "QM Released (Yes/No)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if QM Released (Yes/No).';
                    Editable = false;
                    Importance = Promoted;
                }
                field("QM Released Date"; "QM Released Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the QM Released Date.';
                    Editable = false;
                }
                field("QM Released User"; "QM Released User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the QM Released User.';
                    Editable = false;
                }
                field("Finishing Date"; "Finishing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing Date.';
                    Editable = false;
                }
                field("Finishing Time"; "Finishing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing Time.';
                    Editable = false;
                }
                field("Finished by User"; "Finished by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finished by User.';
                    Editable = false;
                }
                field(Finished2; Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finished2.';
                    Editable = false;
                }
                field("Total Qty. Received"; "Total Qty. Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Qty. Received.';
                }
                field("Quality Check Qty."; "Quality Check Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quality Check Qty.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("Item No.");
            }
            part(Artikelfarben; "BET FN Model Assgd Colrs FactB")
            {
                ApplicationArea = All;
                Caption = 'Artikelfarben';
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            part(Control5079261; "BET FN Assgd Wshg Lbls FactB")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Item No." = FIELD("Item No.");
            }
            systempart(Control5079201; Links)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Co&mments")
            {
                ApplicationArea = All;
                Caption = 'Co&mments';
                Tooltip = 'Co&mments';
                Image = ViewComments;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN Quality Check Comments";
                RunPageLink = "No." = FIELD("No."),
                              "Document Line No." = CONST(0);
            }
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release';
                Tooltip = 'Release';
                Image = ReleaseShipment;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    ReleaseQualityCheckQst: Label 'Do you really want to release quality check %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(ReleaseQualityCheckQst, false, "No.") then
                        WhseReceiptQualityMgt_LC.ReleaseQualityCheckDocument(Rec);
                end;
            }
            action(Finish)
            {
                ApplicationArea = All;
                Caption = 'Finish QS';
                Tooltip = 'Finish QS';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    FinishQualityControlQst: Label 'Do you really want to finish Quality Control %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(FinishQualityControlQst, false, "No.") then
                        WhseReceiptQualityMgt_LC.FinishQualityCheckDocument(Rec);
                end;
            }
            action(ResetStatus)
            {
                ApplicationArea = All;
                Caption = 'Reset Status';
                Tooltip = 'Reset Status';
                Image = ResetStatus;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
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
                    ApplicationArea = All;
                    Caption = 'Transfer Outstanding Qty (QM)';
                    Tooltip = 'Transfer Outstanding Qty (QM)';
                    Ellipsis = true;
                    Image = TransferOrder;

                    trigger OnAction()
                    var
                        WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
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
                ApplicationArea = All;
                Caption = '&External Documents';
                Tooltip = '&External Documents';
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
            action("Value Entries")
            {
                ApplicationArea = All;
                Caption = 'Value Entries';
                Tooltip = 'Value Entries';
                Image = History;
                RunObject = Page "Value Entries";
                RunPageLink = "Document No." = FIELD("No.");
            }
            action("Model Card")
            {
                ApplicationArea = All;
                Caption = 'Model Card';
                Tooltip = 'Model Card';
                Image = Item;
                RunObject = Page "BET FN Model Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("Transfer Orders")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Orders';
                    Tooltip = 'Transfer Orders';
                    Image = TransferOrder;
                    RunObject = Page "Transfer Orders";
                    RunPageLink = "BET FN Source Type" = CONST(5407591),
                                  "BET FN Source No" = FIELD("No.");
                }
                action("S&hipments")
                {
                    ApplicationArea = All;
                    Caption = 'S&hipments';
                    Tooltip = 'S&hipments';
                    Image = Shipment;
                    RunObject = Page "Posted Transfer Shipments";
                    RunPageLink = "BET FN Source Type" = CONST(5407591),
                                  "BET FN Source No" = FIELD("No.");
                }
                action("Re&ceipts")
                {
                    ApplicationArea = All;
                    Caption = 'Re&ceipts';
                    Tooltip = 'Re&ceipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Transfer Receipts";
                    RunPageLink = "BET FN Source Type" = CONST(5407591),
                                  "BET FN Source No" = FIELD("No.");
                }
                action("Posted Whse. Receipt")
                {
                    ApplicationArea = All;
                    Caption = 'Posted Whse. Receipt';
                    Tooltip = 'Posted Whse. Receipt';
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
                ApplicationArea = All;
                Caption = 'QS Report';
                Tooltip = 'QS Report';
                Image = PrintReport;

                trigger OnAction()
                var
                    QualityCheckLine_LT: Record "BET FN Quality Check Line";
                    QualityCheckReport_LR: Report "BET FN Quality Check Report";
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

