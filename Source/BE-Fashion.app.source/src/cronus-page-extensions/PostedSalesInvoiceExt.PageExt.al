/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5407815 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
{
    layout
    {
        modify(Cancelled)
        {
            Visible = not Cancelled;
        }

        addafter(Closed)
        {
            field(NoCommission; "No Commission")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies if the document has no commission.';
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("Payment Terms Description"; "Payment Terms Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Terms Description.';
            }
        }

        addafter("Payment Method Code")
        {
            field("Payment Method Description"; "Payment Method Description")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Payment Method Description.';
            }
        }

        addafter("Shipment Method Code")
        {
            field("Shipment Method Description"; "Shipment Method Description")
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
            group(EDI)
            {
                Caption = 'EDI';
                action("Create OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'Create OUT INVOIC';
                    Tooltip = 'Create OUT INVOIC';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EDIExportHandler_LT: Record "EDI Export Handler";
                        EDIExportMgt_LC: Codeunit "EDI Export Mgt.";
                    begin
                        // BEDAV BL 17.05.2016 ...
                        EDIExportMgt_LC.CreateEdiExportHandlerEntry(Database::"Sales Invoice Header", 0, "No.",
                                        EDIExportHandler_LT."EDI Document Type"::"OUT INVOIC", EDIExportHandler_LT, EDIExportHandler_LT.Status::Create, true, 0);

                        // ... BEDAV BL 17.05.2016
                    end;
                }
            }
        }

        addafter(ActivityLog)
        {
            action("Create E-Mail Batch")
            {
                ApplicationArea = All;
                Caption = 'Create E-Mail Batch';
                Tooltip = 'Create E-Mail Batch';
                Image = MailAttachment;

                trigger OnAction()
                var
                    EMailDocumentMgt_LC: Codeunit "E - Mail Document Mgt.";
                begin
                    // Fashion BEDAV SF 23.03.16
                    Clear(EMailDocumentMgt_LC);
                    EMailDocumentMgt_LC.CreateAndSendEMailDocumentEntryFromDocument(Database::"Sales Invoice Header", 0, "No.");
                end;
            }
        }

        addafter(CreateCreditMemo)
        {
            action("No Commission")
            {
                ApplicationArea = All;
                Caption = 'No Commission';
                Tooltip = 'No Commission';
                Image = DeactivateDiscounts;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "Commission Mgt.";
                begin
                    // beterna MTH 07.03.17...
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.SetSalesInvoiceCommissionBlocked(Rec, true);
                    // ...beterna MTH 07.03.17
                end;
            }
            action("Commission allowed")
            {
                ApplicationArea = All;
                Caption = 'Commission allowed';
                Tooltip = 'Commission allowed';
                Image = ActivateDiscounts;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "Commission Mgt.";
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
            Enabled = Cancelled or Corrective;
        }

        addafter(ShowCreditMemo)
        {
            action("Sales &Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales &Orders';
                Tooltip = 'Sales &Orders';
                Image = SalesInvoice;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    AvailabilityCalcMgt_LC.ShowSalesOrdersFromInvoice("No.");
                end;
            }
            action("A&rchived Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'A&rchived Sales Orders';
                Tooltip = 'A&rchived Sales Orders';
                Image = Archive;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    AvailabilityCalcMgt_LC: Codeunit "Availability Calc. Mgt.";
                begin
                    AvailabilityCalcMgt_LC.ShowArchSalesOrdersFromInvoice("No.");
                end;
            }
            action("E-Mail Entries")
            {
                ApplicationArea = All;
                Caption = 'E-Mail Entries';
                Tooltip = 'E-Mail Entries';
                Image = Entries;
                RunObject = Page "E - Mail Document Entries";
                RunPageLink = "Source Type" = CONST(112),
                                  "Source No." = FIELD("No.");
            }
        }

        addafter(Correct)
        {
            group(Action5079204)
            {
                Caption = 'EDI';
                action("OUT INVOIC")
                {
                    ApplicationArea = All;
                    Caption = 'OUT INVOIC';
                    Tooltip = 'OUT INVOIC';
                    Image = List;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "EDI Export Handler List";
                    RunPageLink = "Source Type" = CONST(112),
                                  "Source No." = FIELD("No."),
                                  "Source Subtype" = CONST(0);
                    RunPageView = SORTING("Entry No.");
                }
            }
        }
    }
}
