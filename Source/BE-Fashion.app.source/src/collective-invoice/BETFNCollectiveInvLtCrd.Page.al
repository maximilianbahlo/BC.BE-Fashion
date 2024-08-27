/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407840 "BET FN Collective Inv Lt Crd"
{

    Caption = 'Collective Invoice List';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN Collective Inv Lt Hdr";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = Rec.Status = Rec.Status::Open;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Association No."; Rec."Association No.")
                {
                    ToolTip = 'Specifies the Association No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                    Importance = Promoted;
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Date Filter"; Rec."Date Filter")
                    {
                        ToolTip = 'Specifies the date filter. All posted sales invoices and posted credit memos with a posting date within the filter will be added to the document.';
                    }
                }
            }
            part(Lines; "BET FN Collective Inv Lt Subp")
            {
                Editable = Rec.Status = Rec.Status::Open;
                SubPageLink = "Document No." = field("No.");
            }
            group(Cancel)
            {
                Caption = 'Cancellation';
                Editable = false;
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies if document is canceled.';
                }
                field("Cancel DateTime"; Rec."Cancel DateTime")
                {
                    ToolTip = 'Specifies the date and time of the cancellation.';
                }
                field("Cancel User ID"; Rec."Cancel User ID")
                {
                    ToolTip = 'Specifies the user that has cancelled the document.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079206; Links)
            {
                Visible = false;
            }
            systempart(Control5079202; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Calculate)
            {
                Caption = 'Calculate';
                ToolTip = 'Add all posted sales invoices and posted credit memos that match the filter criteria.';
                Image = Calculate;
                ShortcutKey = 'F7';

                trigger OnAction()
                begin
                    //Testweise Header und uebergeben besorgen
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.GetDocuments(Rec);
                end;
            }
            action("Cancel Collective Invoice List")
            {
                Caption = 'Cancel';
                ToolTip = 'Cancel the collective invoice list.';
                Image = Cancel;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.CancelInvoiceList(Rec, true, true);
                end;
            }
            action("Reset Cancellation")
            {
                Caption = 'Reset Cancellation';
                ToolTip = 'Reset the cancellation of the collective invoice list.';
                Image = ReopenCancelled;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.CancelInvoiceList(Rec, false, true);
                end;
            }
            action("Create EDI Data")
            {
                Caption = 'Create OUT INVOIC';
                ToolTip = 'Create OUT INVOIC';
                Image = CreateDocument;

                trigger OnAction()
                begin
                    CallCreateEDIINVOIC();
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                ToolTip = 'Release';
                Image = ReleaseDoc;
                ShortcutKey = 'Ctrl+F9';

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.ReleaseInvoiceList(Rec);
                end;
            }
            action("Re&open")
            {
                Caption = 'Reopen';
                ToolTip = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.ReOpenInvoiceList(Rec);
                end;
            }
        }
        area(Reporting)
        {
            action(PrintInvoiceList)
            {
                Caption = 'Print';
                ToolTip = 'Print the Collective Invoice List';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.PrintInvoiceList(Rec);
                end;
            }
            action(SendEmailPDF)
            {
                Caption = 'Send as E-Mail';
                ToolTip = 'Send the collective invoice list as an e-mail attachment to the customer.';
                Image = SendEmailPDF;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.SendInvoiceListEMail(Rec);
                end;
            }
            action(PrintAllDocumentsInList)
            {
                Caption = 'Print Documents';
                ToolTip = 'Print all posted sales invoices and posted credit memos that are contained in the collective invoice list.';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.PrintAllDocuments(Rec); //Echtdruck
                end;
            }
            action(PrintAllDocumentsInListAsPDF)
            {
                Caption = 'Download Documents';
                ToolTip = 'Download all posted sales invoices and posted credit memos that are contained in the collective invoice list as PDF.';
                Image = Export;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.PrintAllDocumentsAsPDF2(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Calculate_Promoted; Calculate)
                {
                }
                actionref(PrintInvoiceList_Promoted; PrintInvoiceList)
                {
                }
                actionref(Release_Promoted; Release)
                {
                }
                actionref("Re&open_Promoted"; "Re&open")
                {
                }
            }
        }
    }

    var
        InvoiceListMgt_GC: Codeunit "BET FN Collective Inv Lt Mgt";

    /// <summary>
    /// CallCreateEDIINVOIC.
    /// </summary>
    procedure CallCreateEDIINVOIC()
    begin
        Clear(InvoiceListMgt_GC);
        InvoiceListMgt_GC.CreateEDIINVOIC(Rec, true);
    end;
}

