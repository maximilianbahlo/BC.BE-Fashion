page 5079489 "IN INVOIC"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Documents';
    SourceTable = "IN INVOIC Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                        Editable = false;
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                        Editable = false;
                    }
                    field("Error Text"; "Error Text")
                    {
                        Editable = false;
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                        Editable = false;
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                        Editable = false;
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                        Editable = false;
                    }
                    field("Document Type"; "Document Type")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                    field("Posted Document No."; "Posted Document No.")
                    {
                    }
                    field("Sum Quantity Difference"; "Sum Quantity Difference")
                    {
                    }
                    field("Sum Amount Difference"; "Sum Amount Difference")
                    {
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; "Message Name")
                    {
                        Editable = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control1000000042; "IN INVOIC Subform")
            {
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("Buy-from Vendor No. (int.)"; "Buy-from Vendor No. (int.)")
                {
                }
                field("Buy-From Vendor Name (int.)"; "Buy-From Vendor Name (int.)")
                {
                }
                field("Pay-to Vendor No. (int.)"; "Pay-to Vendor No. (int.)")
                {
                }
                field("Consignment Vendor (int.)"; "Consignment Vendor (int.)")
                {
                }
                field("Invoice Date (internal)"; "Invoice Date (internal)")
                {
                }
                field("Valuta Date (internal)"; "Valuta Date (internal)")
                {
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Charge % 1 (internal)"; "Charge % 1 (internal)")
                {
                }
                field("Charge Amount 1 (internal)"; "Charge Amount 1 (internal)")
                {
                }
                field("Charge % 2 (internal)"; "Charge % 2 (internal)")
                {
                }
                field("Charge Amount 2 (internal)"; "Charge Amount 2 (internal)")
                {
                }
                field("Charge % 3 (internal)"; "Charge % 3 (internal)")
                {
                }
                field("Charge Amount 3 (internal)"; "Charge Amount 3 (internal)")
                {
                }
                field("Payable Amount (int.)"; "Payable Amount (int.)")
                {
                }
                field("Referring Document No. (int.)"; "Referring Document No. (int.)")
                {
                }
                field("Consignment Invoice (int.)"; "Consignment Invoice (int.)")
                {
                }
                field("Amount all Doc. (int.)"; "Amount all Doc. (int.)")
                {
                }
                field("Amount Diff. all Doc. (int.)"; "Amount Diff. all Doc. (int.)")
                {
                }
                field("Amount Diff. % all Doc. (int.)"; "Amount Diff. % all Doc. (int.)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purchase Invoice"; "Create Purchase Invoice")
                {
                }
                field("Create Purchase Cr. Memo"; "Create Purchase Cr. Memo")
                {
                }
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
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
                    Visible = false;
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                    Visible = false;
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; "Invoice No. Ref. Credit Memo")
                {
                    Visible = false;
                }
                field("GLN Customer"; "GLN Customer")
                {
                    Visible = false;
                }
                field("VAT ID Customer"; "VAT ID Customer")
                {
                    Visible = false;
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                }
                field("VAT ID Vendor"; "VAT ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("VAT ID Invoice Recipient"; "VAT ID Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; "VAT ID Invoicing Party")
                {
                    Visible = false;
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                Editable = false;
                field("Charge Sign 1"; "Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    Visible = false;
                }
                field("Charge % 1"; "Charge % 1")
                {
                    Visible = false;
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                    Visible = false;
                }
                field("Charge % 2"; "Charge % 2")
                {
                    Visible = false;
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    Visible = false;
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    Visible = false;
                }
                field("Charge % 3"; "Charge % 3")
                {
                    Visible = false;
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    Visible = false;
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                Editable = false;
                field("VAT %"; "VAT %")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Transport Type Code"; "Transport Type Code")
                {
                    Visible = false;
                }
                field("Means of Transport Type Code"; "Means of Transport Type Code")
                {
                    Visible = false;
                }
                field("Carrier Name"; "Carrier Name")
                {
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; "Shipment Methods INCOTERMS")
                {
                    Visible = false;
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
                field("No. of Days for Discount 1"; "No. of Days for Discount 1")
                {
                    Visible = false;
                }
                field("Discount % 1"; "Discount % 1")
                {
                    Visible = false;
                }
                field("Discount Date 1"; "Discount Date 1")
                {
                    Visible = false;
                }
                field("Discount Amount 1"; "Discount Amount 1")
                {
                    Visible = false;
                }
                field("No. of Days for Discount 2"; "No. of Days for Discount 2")
                {
                    Visible = false;
                }
                field("Discount % 2"; "Discount % 2")
                {
                    Visible = false;
                }
                field("Discount Date 2"; "Discount Date 2")
                {
                    Visible = false;
                }
                field("Discount Amount 2"; "Discount Amount 2")
                {
                    Visible = false;
                }
                field("Electronic Signature"; "Electronic Signature")
                {
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                field("Record Key 3"; "Record Key 3")
                {
                }
                field("Line Amount Sum"; "Line Amount Sum")
                {
                    Visible = false;
                }
                field("Charge Amount Sum"; "Charge Amount Sum")
                {
                    Visible = false;
                }
                field("VAT Base Amount"; "VAT Base Amount")
                {
                    Visible = false;
                }
                field("VAT Amount Sum"; "VAT Amount Sum")
                {
                    Visible = false;
                }
                field("Payable Amount"; "Payable Amount")
                {
                }
                field("Discount Base Amount"; "Discount Base Amount")
                {
                    Visible = false;
                }
                field("VAT % 1"; "VAT % 1")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; "Line Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; "VAT Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; "Charge Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT % 2"; "VAT % 2")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; "Line Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; "VAT Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; "Charge Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; "VAT Base Amount VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; "VAT Base Amount VAT % 2")
                {
                    Visible = false;
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("File Name"; "File Name")
                {
                    Editable = false;
                }
                field("Event No."; "Event No.")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part("EDI Error Code Header FactBox"; "EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = CONST(5079475),
                              "Source No." = FIELD("No."),
                              "Source Line No." = CONST(0);
            }
            part("EDI Error Code Subfrom FactBox"; "EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = CONST(5079476),
                              "Source No." = FIELD("Document No."),
                              "Source Line No." = FIELD("Line No.");
            }
            part("EDI Item Information"; "EDI Item Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = Code = FIELD("EAN (internal)");
            }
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Check &IN INVOIC")
                {
                    Caption = 'Check &IN INVOIC';
                    Image = Approve;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                    begin
                        Clear(ININVOICMgt_GC);
                        if Confirm(CreateConversionsQst, false, TableCaption(), "No.") then
                            ININVOICMgt_GC.CheckININVOIC(Rec);
                    end;
                }
                action("&Process IN INVOIC")
                {
                    Caption = '&Process IN INVOIC';
                    Image = New;
                    Promoted = true;
                    PromotedCategory = Process;
                    ShortCutKey = 'Ctrl+1';

                    trigger OnAction()
                    begin
                        Clear(ININVOICMgt_GC);
                        ININVOICMgt_GC.ProcessInINVOIC(Rec, false);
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
                    PromotedCategory = Category4;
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
    }

    var
        ININVOICMgt_GC: Codeunit "IN INVOIC Mgt.";
}

