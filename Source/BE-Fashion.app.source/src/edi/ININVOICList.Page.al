page 5079491 "IN INVOIC List"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // BEDAV OL CZ 15.01.15 anpassung actions
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVOIC List';
    CardPageID = "IN INVOIC";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "IN INVOIC Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Buy-From Vendor Name (int.)"; "Buy-From Vendor Name (int.)")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("INVOIC Document Type"; "INVOIC Document Type")
                {
                }
                field("Invoice No."; "Invoice No.")
                {
                }
                field("Invoice Date"; "Invoice Date")
                {
                }
                field("Valuta Date"; "Valuta Date")
                {
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                }
                field("Customer Order No."; "Customer Order No.")
                {
                }
                field("Invoice No. Ref. Credit Memo"; "Invoice No. Ref. Credit Memo")
                {
                }
                field("GLN Customer"; "GLN Customer")
                {
                }
                field("VAT ID Customer"; "VAT ID Customer")
                {
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("VAT ID Vendor"; "VAT ID Vendor")
                {
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                }
                field("VAT ID Invoice Recipient"; "VAT ID Invoice Recipient")
                {
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                }
                field("VAT ID Invoicing Party"; "VAT ID Invoicing Party")
                {
                }
                field("VAT %"; "VAT %")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("No. of Days for Discount 1"; "No. of Days for Discount 1")
                {
                }
                field("Discount % 1"; "Discount % 1")
                {
                }
                field("Transport Type Code"; "Transport Type Code")
                {
                }
                field("Means of Transport Type Code"; "Means of Transport Type Code")
                {
                }
                field("Carrier Name"; "Carrier Name")
                {
                }
                field("Shipment Methods INCOTERMS"; "Shipment Methods INCOTERMS")
                {
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                }
                field("Charge % 1"; "Charge % 1")
                {
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                }
                field("Charge % 2"; "Charge % 2")
                {
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                }
                field("Charge % 3"; "Charge % 3")
                {
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                }
                field("Discount Date 1"; "Discount Date 1")
                {
                }
                field("Discount Amount 1"; "Discount Amount 1")
                {
                }
                field("No. of Days for Discount 2"; "No. of Days for Discount 2")
                {
                }
                field("Discount % 2"; "Discount % 2")
                {
                }
                field("Discount Date 2"; "Discount Date 2")
                {
                }
                field("Discount Amount 2"; "Discount Amount 2")
                {
                }
                field("Payment Target Days"; "Payment Target Days")
                {
                }
                field("Payment Target Date"; "Payment Target Date")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("Statement No."; "Statement No.")
                {
                }
                field("Record Key 3"; "Record Key 3")
                {
                }
                field("Line Amount Sum"; "Line Amount Sum")
                {
                }
                field("Charge Amount Sum"; "Charge Amount Sum")
                {
                }
                field("VAT Base Amount"; "VAT Base Amount")
                {
                }
                field("VAT Amount Sum"; "VAT Amount Sum")
                {
                }
                field("Payable Amount"; "Payable Amount")
                {
                }
                field("Discount Base Amount"; "Discount Base Amount")
                {
                }
                field("VAT % 1"; "VAT % 1")
                {
                }
                field("Line Amount Sum VAT % 1"; "Line Amount Sum VAT % 1")
                {
                }
                field("VAT Amount Sum VAT % 1"; "VAT Amount Sum VAT % 1")
                {
                }
                field("Charge Amount Sum VAT % 1"; "Charge Amount Sum VAT % 1")
                {
                }
                field("VAT % 2"; "VAT % 2")
                {
                }
                field("Line Amount Sum VAT % 2"; "Line Amount Sum VAT % 2")
                {
                }
                field("VAT Amount Sum VAT % 2"; "VAT Amount Sum VAT % 2")
                {
                }
                field("Charge Amount Sum VAT % 2"; "Charge Amount Sum VAT % 2")
                {
                }
                field("Electronic Signature"; "Electronic Signature")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("1 - Check &IN INVOIC (Selection)")
            {
                Caption = '1 - Check &IN INVOIC (Selection)';
                Image = Approve;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "IN INVOIC Header";
                    CheckInInvoiceDocQst: Label 'Check %1 IN INVOIC Documents?', Comment = '%1';
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if Confirm(StrSubstNo(CheckInInvoiceDocQst, ININVOICHeader_LT.Count()), false) then
                        ININVOICMgt_GC.BatchCheckININVOIC(ININVOICHeader_LT);
                end;
            }
            action("2 - &Verarbeite IN INVOIC (Selection)")
            {
                Caption = '2 - &Verarbeite IN INVOIC (Selection)';
                Image = New;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "IN INVOIC Header";
                    ProcesInInvoicDocQst: Label 'Do you want to process %1 IN INVOIC Documents?', Comment = '%1';
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if Confirm(StrSubstNo(ProcesInInvoicDocQst, ININVOICHeader_LT.Count()), false) then
                        ININVOICMgt_GC.BatchProcessInINVOIC(ININVOICHeader_LT, false);
                end;
            }
            action("Archive Document manually")
            {
                Caption = 'Archive Document manually';
                Image = DeleteAllBreakpoints;
                //The property 'PromotedIsBig' can only be set if the property 'Promoted' is set to 'true'
                //PromotedIsBig = true;

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "IN INVOIC Header";
                    EDIMgt_LC: Codeunit "EDI Mgt.";
                    RecRef_LTR: RecordRef;
                begin
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    RecRef_LTR.GetTable(ININVOICHeader_LT);
                    EDIMgt_LC.MoveEDIRecordManualToArchive(RecRef_LTR);
                end;
            }
            action("Öffne EK-Rechnungen")
            {
                Caption = 'Open Document';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PurchaseHeader_LT: Record "Purchase Header";
                begin
                    Clear(ININVOICMgt_GC);
                    if "Create Purchase Invoice" then
                        ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::Invoice)
                    else
                        ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::"Credit Memo");
                end;
            }
        }
    }

    var
        ININVOICMgt_GC: Codeunit "IN INVOIC Mgt.";
}

