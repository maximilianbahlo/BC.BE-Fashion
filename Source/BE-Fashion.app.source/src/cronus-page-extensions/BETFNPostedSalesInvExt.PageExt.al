/// <summary>
/// [cronus-page-extensions]
/// Modules: [email]
/// </summary>
pageextension 5407815 "BET FN Posted Sales Inv Ext" extends "Posted Sales Invoice"
{
    layout
    {
        modify(Cancelled)
        {
            Visible = not Rec.Cancelled;
        }

        addafter(Closed)
        {
            field("BET FN No Commission"; Rec."BET FN No Commission")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document has no commission.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Shipment Method Description.';
            }
        }
    }

    actions
    {
        addfirst(processing)
        {
            group("BET FN EDI2")
            {
                Caption = 'EDI';
                action("BET FN Create OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT INVOIC';
                    Tooltip = 'Create OUT INVOIC';
                    Image = CreateDocument;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "BET FN EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "BET FN EDI Export Mgt";
                    begin
                        // BEDAV BL 17.05.2016 ...
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Invoice Header", 0, Rec."No.",
                                        EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);

                        // ... BEDAV BL 17.05.2016
                    end;
                }
            }
        }

        addafter(ActivityLog)
        {
            action("BET FN Create  Mailing Batch")
            {
                ApplicationArea = All;
                Caption = 'Create E-Mail Batch';
                Tooltip = 'Create E-Mail Batch';
                Image = MailAttachment;

                trigger OnAction()
                var
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    // Fashion BEDAV SF 23.03.16
                    Clear(BETFNEmailDocumentMgt);
                    BETFNEmailDocumentMgt.CreateAndSendEmailDocumentEntryFromDocument(Database::"Sales Invoice Header", Rec.SystemId);
                end;
            }
        }

        addafter(CreateCreditMemo)
        {
            action("BET FN No Commission2")
            {
                ApplicationArea = All;
                Caption = 'No Commission';
                Tooltip = 'No Commission';
                Image = DeactivateDiscounts;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    // beterna MTH 07.03.17...
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.SetSalesInvoiceCommissionBlocked(Rec, true);
                    // ...beterna MTH 07.03.17
                end;
            }
            action("BET FN Commission Allowed")
            {
                ApplicationArea = All;
                Caption = 'Commission allowed';
                Tooltip = 'Commission allowed';
                Image = ActivateDiscounts;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "BET FN Commission Mgt";
                begin
                    // beterna MTH 07.03.18...
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.SetSalesInvoiceCommissionBlocked(Rec, false);
                    // ...beterna MTH 07.03.18
                end;
            }
        }

        modify(ShowCreditMemo)
        {
            Enabled = Rec.Cancelled or Rec.Corrective;
        }

        addafter(ShowCreditMemo)
        {
            action("BET FN Sales &Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales &Orders';
                Tooltip = 'Sales &Orders';
                Image = SalesInvoice;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    AvailabilityCalcMgt_LC.ShowSalesOrdersFromInvoice(Rec."No.");
                end;
            }
            action("BET FN A&rchived Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'A&rchived Sales Orders';
                Tooltip = 'A&rchived Sales Orders';
                Image = Archive;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
                begin
                    AvailabilityCalcMgt_LC.ShowArchSalesOrdersFromInvoice(Rec."No.");
                end;
            }
            action("BET FN Mailing Entries")
            {
                ApplicationArea = All;
                Caption = 'E-Mail Entries';
                Tooltip = 'E-Mail Entries';
                Image = Entries;
                RunObject = Page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = CONST(112), "Source SystemId" = field(SystemId);
            }
        }

        addafter("&Invoice")
        {
            group("BET FN EDI")
            {
                Caption = 'EDI';
                action("BET FN OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    Tooltip = 'OUT INVOIC';
                    Image = List;
                    RunObject = Page "BET FN EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(112),
                                  "Source No." = FIELD("No."),
                                  "Source Subtype" = CONST(0);
                    RunPageView = SORTING("Entry No.");
                }
            }
        }
        #region [email]
        addlast(navigation)
        {
            action(BETFNEmailDocumentEntries)
            {
                ApplicationArea = All;
                Caption = 'Email Document Entries';
                Tooltip = 'Show the assigned emails for this document.';
                Image = Email;
                RunObject = Page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = CONST(112),
                              "Source SystemId" = FIELD(SystemId);
            }
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Create OUT INVOIC_Promoted"; "BET FN Create OUT INVOIC")
            {
            }
        }
        addlast(Category_Process)
        {
            actionref("BET FN Sales &Orders_Promoted"; "BET FN Sales &Orders")
            {
            }
            actionref("BET FN A&rchived Sales Orders_Promoted"; "BET FN A&rchived Sales Orders")
            {
            }
            actionref("BET FN OUT INVOIC_Promoted"; "BET FN OUT INVOIC")
            {
            }
        }
        #endregion
    }
}
