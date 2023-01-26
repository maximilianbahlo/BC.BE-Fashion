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

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = Rec.Status = Rec.Status::Open;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                    Editable = false;
                }
                field("Association No."; Rec."Association No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Association No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Importance = Promoted;
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Date Filter"; Rec."Date Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the date filter. All posted sales invoices and posted credit memos with a posting date within the filter will be added to the document.';
                    }
                }
            }
            part(Lines; "BET FN Collective Inv Lt Subp")
            {
                ApplicationArea = All;
                Editable = Rec.Status = Rec.Status::Open;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Cancel)
            {
                Caption = 'Cancellation';
                Editable = false;
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is canceled.';
                }
                field("Cancel DateTime"; Rec."Cancel DateTime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the date and time of the cancellation.';
                }
                field("Cancel User ID"; Rec."Cancel User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has cancelled the document.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079206; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079202; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Calculate)
            {
                ApplicationArea = All;
                Caption = 'Calculate';
                Tooltip = 'Add all posted sales invoices and posted credit memos that match the filter criteria.';
                Image = Calculate;
                ShortCutKey = 'F7';

                trigger OnAction()
                begin
                    //Testweise Header und uebergeben besorgen
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.GetDocuments(Rec);
                end;
            }
            action("Cancel Collective Invoice List")
            {
                ApplicationArea = All;
                Caption = 'Cancel';
                Tooltip = 'Cancel the collective invoice list.';
                Image = Cancel;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.CancelInvoiceList(Rec, true, true);
                end;
            }
            action("Reset Cancellation")
            {
                ApplicationArea = All;
                Caption = 'Reset Cancellation';
                Tooltip = 'Reset the cancellation of the collective invoice list.';
                Image = ReopenCancelled;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.CancelInvoiceList(Rec, false, true);
                end;
            }
            action("Create EDI Data")
            {
                ApplicationArea = All;
                Caption = 'Create OUT INVOIC';
                Tooltip = 'Create OUT INVOIC';
                Image = CreateDocument;

                trigger OnAction()
                begin
                    CallCreateEDIINVOIC();
                end;
            }
            action(Release)
            {
                ApplicationArea = All;
                Caption = 'Re&lease';
                Tooltip = 'Re&lease';
                Image = ReleaseDoc;
                ShortCutKey = 'Ctrl+F9';

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.ReleaseInvoiceList(Rec);
                end;
            }
            action("Re&open")
            {
                ApplicationArea = All;
                Caption = 'Re&open';
                Tooltip = 'Re&open';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.ReOpenInvoiceList(Rec);
                end;
            }
        }
        area(reporting)
        {
            action(PrintInvoiceList)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Tooltip = 'Print the Collective Invoice List';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.PrintInvoiceList(Rec);
                end;
            }
            action(SendEmailPDF)
            {
                ApplicationArea = All;
                Caption = 'Send as E-Mail';
                Tooltip = 'Send the collective invoice list as an e-mail attachment to the customer.';
                Image = SendEmailPDF;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.SendInvoiceListEMail(Rec);
                end;
            }
            action(PrintAllDocumentsInList)
            {
                ApplicationArea = All;
                Caption = 'Print Documents';
                Tooltip = 'Print all posted sales invoices and posted credit memos that are contained in the collective invoice list.';
                Image = Print;

                trigger OnAction()
                begin
                    Clear(InvoiceListMgt_GC);
                    InvoiceListMgt_GC.PrintAllDocuments(Rec); //Echtdruck
                end;
            }
            action(PrintAllDocumentsInListAsPDF)
            {
                ApplicationArea = All;
                Caption = 'Download Documents';
                Tooltip = 'Download all posted sales invoices and posted credit memos that are contained in the collective invoice list as PDF.';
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

    procedure CallCreateEDIINVOIC()
    begin
        Clear(InvoiceListMgt_GC);
        InvoiceListMgt_GC.CreateEDIINVOIC(Rec, true);
    end;
}

