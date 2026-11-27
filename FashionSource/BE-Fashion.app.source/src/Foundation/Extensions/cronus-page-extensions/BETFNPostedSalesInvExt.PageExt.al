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
                Editable = false;
            }
        }

        addafter("Payment Terms Code")
        {
            field("BET FN Payment Terms Desc"; Rec."BET FN Payment Terms Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Payment Method Code")
        {
            field("BET FN Payment Method Desc"; Rec."BET FN Payment Method Desc")
            {
                ApplicationArea = All;
            }
        }

        addafter("Shipment Method Code")
        {
            field("BET FN Shipment Method Desc"; Rec."BET FN Shipment Method Desc")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {

        addafter(ActivityLog)
        {
            action("BET FN Create  Mailing Batch")
            {
                ApplicationArea = All;
                Caption = 'Create E-Mail Batch';
                ToolTip = 'Create E-Mail Batch';
                Image = MailAttachment;

                trigger OnAction()
                var
                    BETFNEmailDocumentMgt: Codeunit "BET FN Email Document Mgt";
                begin
                    Clear(BETFNEmailDocumentMgt);
                    BETFNEmailDocumentMgt.CreateAndSendEmailDocumentEntryFromDocument(Database::"Sales Invoice Header", Rec.SystemId);
                end;
            }
        }

        addafter(CreateCreditMemo)
        {
#pragma warning disable AL0432
            action("BET FN No Commission2")
            {
                ApplicationArea = All;
                Caption = 'No Commission';
                ToolTip = 'No Commission';
                Image = DeactivateDiscounts;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';

                trigger OnAction()
                var
                    BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
                begin
                    Clear(BETFNCommissionMgt);
                    BETFNCommissionMgt.SetSalesInvoiceCommissionBlocked(Rec, true);
                end;
            }
            action("BET FN Commission Allowed")
            {
                ApplicationArea = All;
                Caption = 'Commission allowed';
                ToolTip = 'Commission allowed';
                Image = ActivateDiscounts;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#36047 Pending removal - moved to BE-terna Fashion Commission app (will be removed in 31.0)';
                ObsoleteTag = '29.0';

                trigger OnAction()
                var
                    BETFNCommissionMgt: Codeunit "BET FN Commission Mgt";
                begin
                    Clear(BETFNCommissionMgt);
                    BETFNCommissionMgt.SetSalesInvoiceCommissionBlocked(Rec, false);
                end;
            }
#pragma warning restore AL0432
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
                Caption = 'Sales Orders';
                ToolTip = 'Sales Orders';
                Image = SalesInvoice;

                trigger OnAction()
                var
                    BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
                begin
                    BETFNAvailabilityCalcMgt.ShowSalesOrdersFromInvoice(Rec."No.");
                end;
            }
            action("BET FN A&rchived Sales Orders")
            {
                ApplicationArea = All;
                Caption = 'Archived Sales Orders';
                ToolTip = 'Archived Sales Orders';
                Image = Archive;

                trigger OnAction()
                var
                    BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
                begin
                    BETFNAvailabilityCalcMgt.ShowArchSalesOrdersFromInvoice(Rec."No.");
                end;
            }
            action("BET FN Mailing Entries")
            {
                ApplicationArea = All;
                Caption = 'E-Mail Entries';
                ToolTip = 'E-Mail Entries';
                Image = Entries;
                RunObject = page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = const(112), "Source SystemId" = field(SystemId);
            }
        }

        #region [email]
        addlast(navigation)
        {
            action(BETFNEmailDocumentEntries)
            {
                ApplicationArea = All;
                Caption = 'Email Document Entries';
                ToolTip = 'Show the assigned emails for this document.';
                Image = Email;
                RunObject = page "BET FN Email Document Entries";
                RunPageLink = "Source Type" = const(112),
                              "Source SystemId" = field(SystemId);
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
        }
        #endregion

        #region Invoice Correction
        addafter(CorrectInvoice)
        {
            action(BETFN_CorrectInvoice)
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Correct';
                Image = Undo;
                AboutTitle = 'Correct an invoice';
                AboutText = 'If you have to make adjustments to this invoice, you can post a correction or cancel the invoice entirely. In both cases, a credit memo is created to represent the adjustment you make.';
                ToolTip = 'Reverse this posted invoice. A credit memo will be created and matched with the invoice, and the invoice will be canceled. A new invoice will be created with the same details as this invoice, and you can make necessary adjustments on the new invoice before posting it (Fashion version without resetting Orders).';
                Visible = not Rec.Cancelled and FNCorrectInvoiceWithoutOrders;

                trigger OnAction()
                var
                    CorrectPstdSalesInvYesNo: Codeunit "CorrectPstdSalesInvYesNoFuncs";
                begin
                    if CorrectPstdSalesInvYesNo.CorrectInvoice(Rec) then
                        CurrPage.Close();
                end;
            }
        }

        addbefore(CorrectInvoice_Promoted)
        {
            actionref(BETFN_CorrectInvoice_Promoted; BETFN_CorrectInvoice) { }
        }

        modify(CorrectInvoice) { Visible = not Rec.Cancelled and not FNCorrectInvoiceWithoutOrders; }
        #endregion Invoice Correction
    }

    var
        FNCorrectInvoiceWithoutOrders: Boolean;

    trigger OnOpenPage()
    var
        CopyDocumentMgtFuncs: Codeunit "BET FN Copy Document Mgt Funcs";
    begin
        FNCorrectInvoiceWithoutOrders := CopyDocumentMgtFuncs.GetFNInvoiceCorrectionWithoutOrders();
    end;
}
