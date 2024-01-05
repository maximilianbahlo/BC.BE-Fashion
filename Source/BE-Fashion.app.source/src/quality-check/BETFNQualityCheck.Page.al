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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079253)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';
                        Importance = Promoted;

                        trigger OnAssistEdit()
                        begin
                            if Rec.AssistEdit() then
                                CurrPage.Update();
                        end;
                    }
                    field("Item No."; Rec."Item No.")
                    {
                        ToolTip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Item Description"; Rec."Item Description")
                    {
                        ToolTip = 'Specifies the Item Description.';
                        Importance = Promoted;
                    }
                    field("First Shipment Date"; Rec."First Shipment Date")
                    {
                        ToolTip = 'Specifies the First Shipment Date.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Pre Measured"; Rec."Pre Measured")
                    {
                        ToolTip = 'Specifies if Pre Measured.';
                        Importance = Additional;
                        Visible = false;
                    }
                    field("Pre Measured by Code"; Rec."Pre Measured by Code")
                    {
                        ToolTip = 'Specifies the Pre Measured by Code.';
                        Importance = Additional;
                        Visible = false;
                    }
                }
                group(Control5079243)
                {
                    ShowCaption = false;
                    field("Creation Date"; Rec."Creation Date")
                    {
                        ToolTip = 'Specifies the Creation Date.';
                        Editable = false;
                        Visible = false;
                        Importance = Additional;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Creation Time"; Rec."Creation Time")
                    {
                        ToolTip = 'Specifies the Creation Time.';
                        Editable = false;
                        Visible = false;
                        Importance = Additional;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("Created By User"; Rec."Created By User")
                    {
                        ToolTip = 'Specifies the creating User.';
                        Editable = false;
                        Visible = false;
                        Importance = Additional;
                        Enabled = false;
                        ObsoleteState = Pending;
                        ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                        ObsoleteTag = '23.1';
                    }
                    field("QM Released (Yes/No)2"; Rec."QM Released (Yes/No)")
                    {
                        ToolTip = 'Specifies if QM Released (Yes/No).';
                        Editable = false;
                        Importance = Promoted;
                        Visible = false;
                    }
                    field("Transfer Order QM Qty. Created"; Rec."Transfer Order QM Qty. Created")
                    {
                        ToolTip = 'Specifies if the Transfer Order for the QM-Quantity was created.';
                        Editable = false;
                    }
                    field(Finished; Rec.Finished)
                    {
                        ToolTip = 'Specifies if the process is finished.';
                        Editable = false;
                    }
                    field("Tech. Status Comment"; Rec."Tech. Status Comment")
                    {
                        ToolTip = 'Specifies the Comment.';
                    }
                    field("Quality Check Rating"; Rec."Quality Check Rating")
                    {
                        ToolTip = 'Specifies the Quality Check Rating.';
                    }
                    field("Quality Check Rating Descr."; Rec."Quality Check Rating Descr.")
                    {
                        ToolTip = 'Specifies the Quality Check Rating Description.';
                    }
                    field("Comments Exists"; Rec."Comments Exists")
                    {
                        ToolTip = 'Specifies if comments exist.';
                    }
                }
            }
            part(QualityCheckSubpage; "BET FN Quality Check Subpage")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
            }
            part(Zeilenkritieren; "BET FN Assgd Qlty Chk Ln Crit")
            {
                Caption = 'Zeilenkritieren';
                Provider = QualityCheckSubpage;
                SubPageLink = "Source Type" = const(5407591),
                              "Source No." = field("Document No."),
                              "Source Line No." = field("Line No.");
            }
            group("Order")
            {
                Caption = 'Purchase Order';
                group(Control5079229)
                {
                    ShowCaption = false;
                    field("Order No."; Rec."Order No.")
                    {
                        ToolTip = 'Specifies the Purchase Order No.';
                        Editable = false;
                        Importance = Promoted;
                    }
                    field("Whse. Receipt No."; Rec."Whse. Receipt No.")
                    {
                        ToolTip = 'Specifies the Whse. Receipt No.';
                        Editable = false;
                    }
                    field("QM Location Code"; Rec."QM Location Code")
                    {
                        ToolTip = 'Specifies the QM Location Code.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Target Location"; Rec."Target Location")
                    {
                        ToolTip = 'Specifies the Target Location.';
                        Editable = false;
                    }
                }
                group(Control5079222)
                {
                    ShowCaption = false;
                    field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                    {
                        ToolTip = 'Specifies the Buy-from Vendor No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Vendor Name"; Rec."Vendor Name")
                    {
                        ToolTip = 'Specifies the Vendor Name.';
                        Importance = Promoted;
                    }
                    field("Agency No."; Rec."Agency No.")
                    {
                        ToolTip = 'Specifies the Agency No.';
                        Editable = false;
                    }
                    field("Agency Name"; Rec."Agency Name")
                    {
                        ToolTip = 'Specifies the Agency Name.';
                    }
                    field("Factory No."; Rec."Factory No.")
                    {
                        ToolTip = 'Specifies the Factory No.';
                        Editable = false;
                        Importance = Additional;
                    }
                    field("Factory Name"; Rec."Factory Name")
                    {
                        ToolTip = 'Specifies the Factory Name.';
                        Importance = Promoted;
                    }
                }
            }
            group(Status)
            {
                Caption = 'Status';
                field("At least one piece is blocked"; Rec."At least one piece is blocked")
                {
                    ToolTip = 'Specifies if at least one item is blocked.';
                    Visible = false;
                }
                field("QM Released (Yes/No)"; Rec."QM Released (Yes/No)")
                {
                    ToolTip = 'Specifies if QM Released (Yes/No).';
                    Editable = false;
                    Importance = Promoted;
                }
                field("QM Released Date"; Rec."QM Released Date")
                {
                    ToolTip = 'Specifies the QM Released Date.';
                    Editable = false;
                }
                field("QM Released User"; Rec."QM Released User")
                {
                    ToolTip = 'Specifies the QM Released User.';
                    Editable = false;
                }
                field("Finishing Date"; Rec."Finishing Date")
                {
                    ToolTip = 'Specifies the Finishing Date.';
                    Editable = false;
                }
                field("Finishing Time"; Rec."Finishing Time")
                {
                    ToolTip = 'Specifies the Finishing Time.';
                    Editable = false;
                }
                field("Finished by User"; Rec."Finished by User")
                {
                    ToolTip = 'Specifies the Finished by User.';
                    Editable = false;
                }
                field(Finished2; Rec.Finished)
                {
                    ToolTip = 'Specifies the Finished2.';
                    Editable = false;
                }
                field("Total Qty. Received"; Rec."Total Qty. Received")
                {
                    ToolTip = 'Specifies the Total Qty. Received.';
                }
                field("Quality Check Qty."; Rec."Quality Check Qty.")
                {
                    ToolTip = 'Specifies the Quality Check Qty.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079204; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
            }
            part(Artikelfarben; "BET FN Model Assgd Colrs FactB")
            {
                Caption = 'Artikelfarben';
                SubPageLink = "Item No." = field("Item No.");
            }
            part(Control5079261; "BET FN Assgd Wshg Lbls FactB")
            {
                Editable = false;
                SubPageLink = "Item No." = field("Item No.");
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
        area(Processing)
        {
            action("Co&mments")
            {
                Caption = 'Comments';
                ToolTip = 'Comments';
                Image = ViewComments;
                RunObject = page "BET FN Quality Check Comments";
                RunPageLink = "No." = field("No."),
                              "Document Line No." = const(0);
            }
            action(Release)
            {
                Caption = 'Release QS';
                ToolTip = 'Release QS';
                Image = ReleaseShipment;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReleaseQualityCheckQst: Label 'Do you really want to release quality check %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if ConfirmManagement.GetResponse(StrSubstNo(ReleaseQualityCheckQst, Rec."No."), false) then
                        WhseReceiptQualityMgt_LC.ReleaseQualityCheckDocument(Rec);
                end;
            }
            action(Finish)
            {
                Caption = 'Finish QS';
                ToolTip = 'Finish QS';
                Image = ReleaseDoc;

                trigger OnAction()
                var
                    WhseReceiptQualityMgt_LC: Codeunit "BET FN Warehouse Rcpt Qlty Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    FinishQualityControlQst: Label 'Do you really want to finish Quality Control %1?', Comment = '%1';
                begin
                    Clear(WhseReceiptQualityMgt_LC);
                    if ConfirmManagement.GetResponse(StrSubstNo(FinishQualityControlQst, Rec."No."), false) then
                        WhseReceiptQualityMgt_LC.FinishQualityCheckDocument(Rec);
                end;
            }
            action(ResetStatus)
            {
                Caption = 'Reset Status';
                ToolTip = 'Reset Status';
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
                    Caption = 'Transfer Outstanding Qty (QM)';
                    ToolTip = 'Transfer Outstanding Qty (QM)';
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
                    Caption = 'Transfer Outstanding Qty (QM)';
                    ToolTip = 'Transfer Outstanding Qty (QM).';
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
        area(Navigation)
        {
            action("&External Documents")
            {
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
                Caption = 'Value Entries';
                ToolTip = 'Value Entries';
                Image = History;
                RunObject = page "Value Entries";
                RunPageLink = "Document No." = field("No.");
            }
            action("Model Card")
            {
                Caption = 'Model Card';
                ToolTip = 'Model Card';
                Image = Item;
                RunObject = page "BET FN Model Card";
                RunPageLink = "No." = field("Item No.");
            }
            group(Documents)
            {
                Caption = 'Documents';
                Image = Documents;
                action("Transfer Orders")
                {
                    Caption = 'Transfer Orders';
                    ToolTip = 'Transfer Orders';
                    Image = TransferOrder;
                    RunObject = page "Transfer Orders";
                    RunPageLink = "BET FN Source Type" = const(5407591),
                                  "BET FN Source No" = field("No.");
                }
                action("S&hipments")
                {
                    Caption = 'Shipments';
                    ToolTip = 'Shipments';
                    Image = Shipment;
                    RunObject = page "Posted Transfer Shipments";
                    RunPageLink = "BET FN Source Type" = const(5407591),
                                  "BET FN Source No" = field("No.");
                }
                action("Re&ceipts")
                {
                    Caption = 'Receipts';
                    ToolTip = 'Receipts';
                    Image = PostedReceipts;
                    RunObject = page "Posted Transfer Receipts";
                    RunPageLink = "BET FN Source Type" = const(5407591),
                                  "BET FN Source No" = field("No.");
                }
                action("Posted Whse. Receipt")
                {
                    Caption = 'Posted Whse. Receipt';
                    ToolTip = 'Posted Whse. Receipt';
                    Image = PostedReceipts;
                    RunObject = page "Posted Whse. Receipt List";
                    RunPageLink = "No." = field("Posted Whse. Receipt No.");
                }
            }
        }
        area(Reporting)
        {
            action(QSReport)
            {
                Caption = 'QS Report';
                ToolTip = 'QS Report';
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

