/// <summary>
/// [collective-invoice]
/// Modules: 
/// </summary>
page 5407840 "BET FN Collective Inv Lt Crd"
{
    // beterna MTH 25.10.2018 Objekt erstellt

    Caption = 'Collective Invoice List Card';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "BET FN Collective Inv Lt Hdr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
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
                group("Filter")
                {
                    Caption = 'Filter';
                    field("Date Filter"; Rec."Date Filter")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Date Filter.';
                    }
                    group(Control5079212)
                    {
                        ShowCaption = false;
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
                    }
                }
            }
            part(Zeilen; "BET FN Collective Inv Lt Subp")
            {
                ApplicationArea = All;
                Editable = Rec.Status = Rec.Status::Open;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group(Cancel)
            {
                Caption = 'Cancel';
                Editable = false;
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document is canceled.';
                }
                field("Cancel DateTime"; Rec."Cancel DateTime")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel DateTime.';
                }
                field("Cancel User ID"; Rec."Cancel User ID")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel User ID.';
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
            group(Funktion)
            {
                action(Calculate)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate';
                    Tooltip = 'Calculate';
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
                    ApplicationArea = All;
                    Caption = 'Cancel Invoice List';
                    Tooltip = 'Cancel Invoice List';
                    Image = Cancel;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.CancelInvoicList(Rec, true, true);
                    end;
                }
                action("Reset Cancel Invoice List")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Cancel Invoice List';
                    Tooltip = 'Reset Cancel Invoice List';
                    Image = ReopenCancelled;

                    trigger OnAction()
                    begin
                        Clear(InvoiceListMgt_GC);
                        InvoiceListMgt_GC.CancelInvoicList(Rec, false, true);
                    end;
                }
                action("Create EDI Data")
                {
                    ApplicationArea = All;
                    Caption = 'Create EDI Data';
                    Tooltip = 'Create EDI Data';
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
                    ApplicationArea = All;
                    Caption = 'Re&lease';
                    Tooltip = 'Re&lease';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedOnly = true;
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
                    ApplicationArea = All;
                    Caption = 'Re&open';
                    Tooltip = 'Re&open';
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
                    ApplicationArea = All;
                    Caption = 'Print Invoice List';
                    Tooltip = 'Print Invoice List';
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
                    ApplicationArea = All;
                    Caption = 'Send Invoice List E-Mail';
                    Tooltip = 'Send Invoice List E-Mail';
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
                    ApplicationArea = All;
                    Caption = 'Print all Documents in Invoice List';
                    Tooltip = 'Print all Documents in Invoice List';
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
                    ApplicationArea = All;
                    Caption = 'Print all Documents in Invoice List as PDF';
                    Tooltip = 'Print all Documents in Invoice List as PDF';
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
        InvoiceListMgt_GC: Codeunit "BET FN Collective Inv Lt Mgt";

    [Scope('OnPrem')]
    procedure CallCreateEDIINVOIC()
    begin
        Clear(InvoiceListMgt_GC);
        InvoiceListMgt_GC.CreateEDIINVOIC(Rec, true);
    end;
}

