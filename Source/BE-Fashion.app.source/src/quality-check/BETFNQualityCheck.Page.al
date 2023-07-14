/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
page 5232671 "BET FN Quality Check"
{
    // beterna FD 09.03.17  - #867 Agenturverwaltung

    Caption = 'Quality Check';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN Quality Check Header";
    UsageCategory = None;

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
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Item Description.';
                        Importance = Promoted;
                    }
                    field("First Shipment Date"; Rec."First Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the First Shipment Date.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Pre Measured"; Rec."Pre Measured")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if Pre Measured.';
                        Importance = Additional;
                        Visible = false;
                    }
                    field("Pre Measured by Code"; Rec."Pre Measured by Code")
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
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Date.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Creation Time"; Rec."Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Creation Time.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Created By User"; Rec."Created By User")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the creating User.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("QM Released (Yes/No)2"; Rec."QM Released (Yes/No)")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if QM Released (Yes/No).';
                        Editable = false;
                        Importance = Promoted;
                        Visible = false;
                    }
                    field("Transfer Order QM Qty. Created"; Rec."Transfer Order QM Qty. Created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Transfer Order for the QM-Quantity was created.';
                        Editable = false;
                    }
                    field(Finished; Rec.Finished)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the process is finished.';
                        Editable = false;
                    }
                    field("Tech. Status Comment"; Rec."Tech. Status Comment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Comment.';
                    }
                    field("Quality Check Rating"; Rec."Quality Check Rating")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quality Check Rating.';
                    }
                    field("Quality Check Rating Descr."; Rec."Quality Check Rating Descr.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Quality Check Rating Description.';
                    }
                    field("Comments Exists"; Rec."Comments Exists")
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
                    field("Order No."; Rec."Order No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Purchase Order No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Whse. Receipt No."; Rec."Whse. Receipt No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Whse. Receipt No.';
                        Editable = false;
                    }
                    field("QM Location Code"; Rec."QM Location Code")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the QM Location Code.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Target Location"; Rec."Target Location")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Target Location.';
                        Editable = false;
                    }
                }
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Buy-from Vendor No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Vendor Name.';
                        Importance = Promoted;
                    }
                    field("Agency No."; Rec."Agency No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency No.';
                        Editable = false;
                    }
                    field("Agency Name"; Rec."Agency Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Agency Name.';
                    }
                    field("Factory No."; Rec."Factory No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Factory No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Factory Name"; Rec."Factory Name")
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
                field("At least one piece is blocked"; Rec."At least one piece is blocked")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if at least one item is blocked.';
                    Visible = false;
                }
                field("QM Released (Yes/No)"; Rec."QM Released (Yes/No)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if QM Released (Yes/No).';
                    Editable = false;
                    Importance = Promoted;
                }
                field("QM Released Date"; Rec."QM Released Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the QM Released Date.';
                    Editable = false;
                }
                field("QM Released User"; Rec."QM Released User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the QM Released User.';
                    Editable = false;
                }
                field("Finishing Date"; Rec."Finishing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing Date.';
                    Editable = false;
                }
                field("Finishing Time"; Rec."Finishing Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finishing Time.';
                    Editable = false;
                }
                field("Finished by User"; Rec."Finished by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finished by User.';
                    Editable = false;
                }
                field(Finished2; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Finished2.';
                    Editable = false;
                }
                field("Total Qty. Received"; Rec."Total Qty. Received")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Qty. Received.';
                }
                field("Quality Check Qty."; Rec."Quality Check Qty.")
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
                Caption = 'Comments';
                ToolTip = 'Comments';
                Image = ViewComments;
                RunObject = Page "BET FN Quality Check Comments";
                RunPageLink = "No." = FIELD("No."),
                              "Document Line No." = CONST(0);
            }
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Release QS';
                Tooltip = 'Release QS';
                Image = ReleaseShipment;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    ReleaseQualityCheckQst: Label 'Do you really want to release quality check %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(ReleaseQualityCheckQst, false, Rec."No.") then
                        WhseReceiptQualityMgt_LC.ReleaseQualityCheckDocument(Rec);
                end;
            }
            action(Finish)
            {
                ApplicationArea = All;
                Caption = 'Finish QS';
                Tooltip = 'Finish QS';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    FinishQualityControlQst: Label 'Do you really want to finish Quality Control %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if Confirm(FinishQualityControlQst, false, Rec."No.") then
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
                    Rec.Validate(Finished, false);
                    Rec.Modify();

                    Clear(WhseReceiptQualityMgt_LC);
                    WhseReceiptQualityMgt_LC.ResetQualityCheckDocument(Rec);

                    CurrPage.Update(false);
                end;
            }
            group(Umlagerung)
            {
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Transfer Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("Transfer Outstanding Qty (QM)")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Outstanding Qty (QM)';
                    Tooltip = 'Transfer Outstanding Qty (QM)';
                    Ellipsis = true;
                    Image = TransferOrder;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Transfer Outstanding Qty (QM)2';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    begin
                        Clear(WhseReceiptQualityMgt_LC);
                        WhseReceiptQualityMgt_LC.CallCreateTransferOrderFromQC(Rec);
                    end;
                }
            }
            group("Transfer Group")
            {
                action("Transfer Outstanding Qty (QM)2")
                {
                    ApplicationArea = All;
                    Caption = 'Transfer Outstanding Qty (QM)';
                    Tooltip = 'Transfer Outstanding Qty (QM).';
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
                Caption = 'External Documents';
                ToolTip = 'External Documents';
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
                    Caption = 'Shipments';
                    ToolTip = 'Shipments';
                    Image = Shipment;
                    RunObject = Page "Posted Transfer Shipments";
                    RunPageLink = "BET FN Source Type" = CONST(5407591),
                                  "BET FN Source No" = FIELD("No.");
                }
                action("Re&ceipts")
                {
                    ApplicationArea = All;
                    Caption = 'Receipts';
                    ToolTip = 'Receipts';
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
                    QualityCheckLine_LT.SetRange("Document No.", Rec."No.");
                    Clear(QualityCheckReport_LR);
                    QualityCheckReport_LR.SetTableView(QualityCheckLine_LT);
                    QualityCheckReport_LR.RunModal();
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref("Co&mments_Promoted"; "Co&mments")
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
                actionref(ResetStatus_Promoted; ResetStatus)
                {
                }
                actionref("&External Documents_Promoted"; "&External Documents")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#26463 - Pending removal - Not needed in new grouping, will be removed.';
                    ObsoleteTag = '22.2';
                    Visible = false;
                }
            }
            group(Transfer)
            {
                Caption = 'Transfer';

                actionref(TransferOutstandingQtyQM2_Promoted; "Transfer Outstanding Qty (QM)2")
                {
                }
            }
        }
    }
}

