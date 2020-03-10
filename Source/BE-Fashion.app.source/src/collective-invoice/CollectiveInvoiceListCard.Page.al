page 5407840 "Collective Invoice List Card"
{
    // beterna MTH 25.10.2018 Objekt erstellt

    Caption = 'Collective Invoice List Card';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Collective Invoice List Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                Editable = Status = Status::Open;
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field("Document Date"; "Document Date")
                {
                }
                field(Description; Description)
                {
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Date Filter"; "Date Filter")
                    {
                    }
                    group(Control5079212)
                    {
                        ShowCaption = false;
                        field("Association No."; "Association No.")
                        {
                        }
                        field("Bill-to Customer No."; "Bill-to Customer No.")
                        {
                            Importance = Promoted;
                        }
                    }
                }
            }
            part(Zeilen; "Collective Inv. List Subform")
            {
                Editable = Status = Status::Open;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Cancel)
            {
                Caption = 'Cancel';
                Editable = false;
                field(Canceled; Canceled)
                {
                }
                field("Cancel DateTime"; "Cancel DateTime")
                {
                }
                field("Cancel User ID"; "Cancel User ID")
                {
                }
            }
        }
        area(factboxes)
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
        area(processing)
        {
            group(Funktion)
            {
                action(Calculate)
                {
                    Caption = 'Calculate';
                    Image = Calculate;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'F7';

                    trigger OnAction()
                    begin
                        //Testweise Header und uebergeben besorgen
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.GetDocuments(Rec);
                    end;
                }
                action("Cancel Invoice List")
                {
                    Caption = 'Cancel Invoice List';
                    Image = Cancel;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.CancelInvoicList(Rec, true, true);
                    end;
                }
                action("Reset Cancel Invoice List")
                {
                    Caption = 'Reset Cancel Invoice List';
                    Image = ReopenCancelled;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.CancelInvoicList(Rec, false, true);
                    end;
                }
                action("Create EDI Data")
                {
                    Caption = 'Create EDI Data';
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        CallCreateEDIINVOIC();
                    end;
                }
            }
            group(Action5079232)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                action(Release)
                {
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+F9';

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.ReleaseInvoiceList(Rec);
                    end;
                }
                action("Re&open")
                {
                    Caption = 'Re&open';
                    Image = ReOpen;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.ReOpenInvoiceList(Rec);
                    end;
                }
            }
        }
        area(reporting)
        {
            group(Druck)
            {
                Caption = 'Print';
                action(PrintInvoiceList)
                {
                    Caption = 'Print Invoice List';
                    Image = Print;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        //Invoice List Header an DruckFunktion uebergeben
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.PrintInvoiceList(Rec);
                    end;
                }
                action(SendEmailPDF)
                {
                    Caption = 'Send Invoice List E-Mail';
                    Image = SendEmailPDF;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.SendInvoiceListEMail(Rec);
                    end;
                }
                action(PrintAllDocumentsInList)
                {
                    Caption = 'Print all Documents in Invoice List';
                    Image = Print;

                    trigger OnAction()
                    begin
                        //Invoice List Header an DruckFunktion uebergeben
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.PrintAllDocuments(Rec); //Echtdruck
                    end;
                }
                action(PrintAllDocumentsInListAsPDF)
                {
                    Caption = 'Print all Documents in Invoice List as PDF';
                    Image = PrintDocument;

                    trigger OnAction()
                    begin
                        //Invoice List Header an DruckFunktion uebergeben
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.PrintAllDocumentsAsPDF(Rec); //als PDF
                    end;
                }
            }
        }
    }

    var
        InvoiceListMgt_GC: Codeunit "Collective Invoice List Mgt.";

    [Scope('OnPrem')]
    procedure CallCreateEDIINVOIC()
    begin
        Clear(InvoiceListMgt_GC);
        InvoiceListMgt_GC.CreateEDIINVOIC(Rec, true);
    end;
}

