/// <summary>
/// 
/// 
/// Modules: [edi]
/// </summary>
page 5079489 "BET FN IN INVOIC"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'IN INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVOIC Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ToolTip = 'Specifies the No.';
                        Editable = false;
                    }
                    field(Description; Rec.Description)
                    {
                        ToolTip = 'Specifies the Description.';
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        ToolTip = 'Specifies if document has an error.';
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ToolTip = 'Specifies the Error Text.';
                        Editable = false;
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ToolTip = 'Specifies if the Document has been created.';
                        Editable = false;
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ToolTip = 'Specifies the Document Creation Date.';
                        Editable = false;
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ToolTip = 'Specifies the Document Creation Time.';
                        Editable = false;
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                        ToolTip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ToolTip = 'Specifies the Document No.';
                    }
                    field("Posted Document No."; Rec."Posted Document No.")
                    {
                        ToolTip = 'Specifies the Posted Document No.';
                    }
                    field("Sum Quantity Difference"; Rec."Sum Quantity Difference")
                    {
                        ToolTip = 'Specifies the Sum Quantity Difference.';
                    }
                    field("Sum Amount Difference"; Rec."Sum Amount Difference")
                    {
                        ToolTip = 'Specifies the Sum Amount Difference.';
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ToolTip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ToolTip = 'Specifies the Message Name.';
                        Editable = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ToolTip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ToolTip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control1000000042; "BET FN IN INVOIC Subpage")
            {
                SubPageLink = "Document No." = field("No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ToolTip = 'Specifies the EDI Partner Description.';
                }
                field("Buy-from Vendor No. (int.)"; Rec."Buy-from Vendor No. (int.)")
                {
                    ToolTip = 'Specifies the Buy-from Vendor No. (internal).';
                }
                field("Buy-From Vendor Name (int.)"; Rec."Buy-From Vendor Name (int.)")
                {
                    ToolTip = 'Specifies the Buy-From Vendor Name (internal).';
                }
                field("Pay-to Vendor No. (int.)"; Rec."Pay-to Vendor No. (int.)")
                {
                    ToolTip = 'Specifies the Pay-to Vendor No. (internal).';
                }
                field("Consignment Vendor (int.)"; Rec."Consignment Vendor (int.)")
                {
                    ToolTip = 'Specifies if the vendor is a consignment vendor (internal).';
                }
                field("Invoice Date (internal)"; Rec."Invoice Date (internal)")
                {
                    ToolTip = 'Specifies the Invoice Date (internal).';
                }
                field("Valuta Date (internal)"; Rec."Valuta Date (internal)")
                {
                    ToolTip = 'Specifies the Valuta Date (internal).';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("Charge % 1 (internal)"; Rec."Charge % 1 (internal)")
                {
                    ToolTip = 'Specifies the Charge % 1 (internal).';
                }
                field("Charge Amount 1 (internal)"; Rec."Charge Amount 1 (internal)")
                {
                    ToolTip = 'Specifies the Charge Amount 1 (internal).';
                }
                field("Charge % 2 (internal)"; Rec."Charge % 2 (internal)")
                {
                    ToolTip = 'Specifies the Charge % 2 (internal).';
                }
                field("Charge Amount 2 (internal)"; Rec."Charge Amount 2 (internal)")
                {
                    ToolTip = 'Specifies the Charge Amount 2 (internal).';
                }
                field("Charge % 3 (internal)"; Rec."Charge % 3 (internal)")
                {
                    ToolTip = 'Specifies the Charge % 3 (internal).';
                }
                field("Charge Amount 3 (internal)"; Rec."Charge Amount 3 (internal)")
                {
                    ToolTip = 'Specifies the Charge Amount 3 (internal).';
                }
                field("Payable Amount (int.)"; Rec."Payable Amount (int.)")
                {
                    ToolTip = 'Specifies the Payable Amount (internal).';
                }
                field("Referring Document No. (int.)"; Rec."Referring Document No. (int.)")
                {
                    ToolTip = 'Specifies the Referring Document No. (internal).';
                }
                field("Consignment Invoice (int.)"; Rec."Consignment Invoice (int.)")
                {
                    ToolTip = 'Specifies if the invoice is a consignment invoice.';
                }
                field("Amount all Doc. (int.)"; Rec."Amount all Doc. (int.)")
                {
                    ToolTip = 'Specifies the Amount all Doc. (internal).';
                }
                field("Amount Diff. all Doc. (int.)"; Rec."Amount Diff. all Doc. (int.)")
                {
                    ToolTip = 'Specifies the Amount Diff. all Doc. (internal).';
                }
                field("Amount Diff. % all Doc. (int.)"; Rec."Amount Diff. % all Doc. (int.)")
                {
                    ToolTip = 'Specifies the Amount Diff. % all Doc. (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purchase Invoice"; Rec."Create Purchase Invoice")
                {
                    ToolTip = 'Specifies if a Purchase Invoice will  be created.';
                }
                field("Create Purchase Cr. Memo"; Rec."Create Purchase Cr. Memo")
                {
                    ToolTip = 'Specifies if a Purchase Credit Memo will  be created.';
                }
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                }
                field("INVOIC Document Type"; Rec."INVOIC Document Type")
                {
                    ToolTip = 'Specifies the INVOIC Document Type.';
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ToolTip = 'Specifies the Invoice No.';
                }
                field("Invoice Date"; Rec."Invoice Date")
                {
                    ToolTip = 'Specifies the Invoice Date.';
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ToolTip = 'Specifies the Valuta Date.';
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ToolTip = 'Specifies the Delivery Receipt No.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    ToolTip = 'Specifies the "Invoice No. Ref. Credit Memo".';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                    Visible = false;
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    ToolTip = 'Specifies the VAT ID of the customer.';
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                    ToolTip = 'Specifies the VAT ID of the vendor.';
                    Visible = false;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ToolTip = 'Specifies the GLN of the invoice recipient.';
                    Visible = false;
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    ToolTip = 'Specifies the VAT ID of the Invoice Recipient.';
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    ToolTip = 'Specifies the VAT ID of the invoicing party.';
                    Visible = false;
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                Editable = false;
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ToolTip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 1.';
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ToolTip = 'Specifies the Charge % 1.';
                    Visible = false;
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ToolTip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ToolTip = 'Specifies the Charge Sign 2.';
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 2.';
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ToolTip = 'Specifies the Charge % 2.';
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ToolTip = 'Specifies the Charge Amount 2.';
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ToolTip = 'Specifies the Charge Sign 3.';
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 3.';
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ToolTip = 'Specifies the Charge % 3.';
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ToolTip = 'Specifies the Charge Amount 3.';
                    Visible = false;
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                Editable = false;
                field("VAT %"; Rec."VAT %")
                {
                    ToolTip = 'Specifies the VAT %.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    ToolTip = 'Specifies the Transport Type Code.';
                    Visible = false;
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    ToolTip = 'Specifies the Means of Transport Type Code.';
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ToolTip = 'Specifies the Carrier Name.';
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    ToolTip = 'Specifies the Shipment Methods INCOTERMS.';
                    Visible = false;
                }
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                    ToolTip = 'Specifies the Payment Target Days.';
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                    ToolTip = 'Specifies the Payment Target Date.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ToolTip = 'Specifies the Valuta Days.';
                }
                field("Statement No."; Rec."Statement No.")
                {
                    ToolTip = 'Specifies the Statement No.';
                }
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    ToolTip = 'Specifies the number of Days for Discount 1.';
                    Visible = false;
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    ToolTip = 'Specifies the Discount % 1.';
                    Visible = false;
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    ToolTip = 'Specifies the Discount Date 1.';
                    Visible = false;
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    ToolTip = 'Specifies the Discount Amount 1.';
                    Visible = false;
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    ToolTip = 'Specifies the number of Days for Discount 2.';
                    Visible = false;
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    ToolTip = 'Specifies the Discount % 2.';
                    Visible = false;
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    ToolTip = 'Specifies the Discount Date 2.';
                    Visible = false;
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    ToolTip = 'Specifies the Discount Amount 2.';
                    Visible = false;
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    ToolTip = 'Specifies the Electronic Signature.';
                    Visible = false;
                }
            }
            group(Sum)
            {
                Caption = 'Sum';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ToolTip = 'Specifies the Record Key 3.';
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                    ToolTip = 'Specifies the Line Amount Sum.';
                    Visible = false;
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                    ToolTip = 'Specifies the Charge Amount Sum.';
                    Visible = false;
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    ToolTip = 'Specifies the VAT Base Amount.';
                    Visible = false;
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    ToolTip = 'Specifies the VAT Amount Sum.';
                    Visible = false;
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                    ToolTip = 'Specifies the Payable Amount.';
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                    ToolTip = 'Specifies the Discount Base Amount.';
                    Visible = false;
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    ToolTip = 'Specifies the VAT % 1.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the Line Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the VAT Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the Charge Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    ToolTip = 'Specifies the VAT % 2.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the Line Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the VAT Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the Charge Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; Rec."VAT Base Amount VAT % 1")
                {
                    ToolTip = 'Specifies the VAT Base Amount VAT % 1.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; Rec."VAT Base Amount VAT % 2")
                {
                    ToolTip = 'Specifies the VAT Base Amount VAT % 2.';
                    Visible = false;
                }
            }
            group("Datei Informationen")
            {
                Caption = 'File Properties';
                Editable = false;
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part("EDI Error Code Header FactBox"; "BET FN EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Header FactBox';
                SubPageLink = "Source Type" = const(5079475),
                              "Source No." = field("No."),
                              "Source Line No." = const(0);
            }
            part("EDI Error Code Subfrom FactBox"; "BET FN EDI Error Code FactBox")
            {
                Caption = 'EDI Error Code Lines FactBox';
                Provider = Control1000000042;
                SubPageLink = "Source Type" = const(5079476),
                              "Source No." = field("Document No."),
                              "Source Line No." = field("Line No.");
            }
            part("EDI Item Information"; "BET FN EDI Item Information")
            {
                Caption = 'EDI Item Information';
                Provider = Control1000000042;
                SubPageLink = Code = field("EAN (internal)");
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Check &IN INVOIC")
                {
                    Caption = 'Check IN INVOIC';
                    ToolTip = 'Check IN INVOIC';
                    Image = Approve;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        ConfirmManagement: Codeunit "Confirm Management";
                        CreateConversionsQst: Label 'Check %1 %2 and create possible conversions?', Comment = '%1 %2';
                        RecordVariant: Variant;
                    begin
                        Clear(ININVOICMgt_GC);
                        if ConfirmManagement.GetResponse(StrSubstNo(CreateConversionsQst, Rec.TableCaption(), Rec."No."), false) then begin
                            //ININVOICMgt_GC.CheckININVOIC(Rec);
                            BETFNEDISetup.Get();
                            BETFNEDISetup.TestField("INVOIC Message name");

                            BETFNININVOICHeader := Rec;
                            BETFNININVOICHeader.SetRecFilter();

                            RecordVariant := BETFNININVOICHeader;
                            BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVOIC Message name", RecordVariant, false);

                            if Rec.Find('=') then;
                        end;
                    end;
                }
                action("&Process IN INVOIC")
                {
                    Caption = 'Process IN INVOIC';
                    ToolTip = 'Process IN INVOIC';
                    Image = New;
                    ShortcutKey = 'Ctrl+1';

                    trigger OnAction()
                    var
                        BETFNEDISetup: Record "BET FN EDI Setup";
                        BETFNININVOICHeader: Record "BET FN IN INVOIC Header";
                        BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                        RecordVariant: Variant;
                    begin
                        //Clear(ININVOICMgt_GC);
                        //ININVOICMgt_GC.ProcessInINVOIC(Rec, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");

                        BETFNININVOICHeader := Rec;
                        BETFNININVOICHeader.SetRecFilter();

                        RecordVariant := BETFNININVOICHeader;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, false, false);

                        if Rec.Find('=') then;
                    end;
                }
                action("Archive Document manually")
                {
                    Caption = 'Archive Document manually';
                    ToolTip = 'Archive Document manually';
                    Image = DeleteAllBreakpoints;

                    trigger OnAction()
                    var
                        ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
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
                    ToolTip = 'Open Document';
                    Image = OpenJournal;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Open Document';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        Clear(ININVOICMgt_GC);
                        if Rec."Create Purchase Invoice" then
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::Invoice)
                        else
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::"Credit Memo");
                    end;
                }
                action("Open Document")
                {
                    Caption = 'Open Document';
                    ToolTip = 'Open Document.';
                    Image = OpenJournal;

                    trigger OnAction()
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        Clear(ININVOICMgt_GC);
                        if Rec."Create Purchase Invoice" then
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::Invoice)
                        else
                            ININVOICMgt_GC.OpenDocuments(Rec, PurchaseHeader_LT."Document Type"::"Credit Memo");
                    end;
                }
            }
            action(DownloadFile)
            {
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';

                actionref("Check &IN INVOIC_Promoted"; "Check &IN INVOIC")
                {
                }
                actionref("&Process IN INVOIC_Promoted"; "&Process IN INVOIC")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Documents', Comment = 'Generated from the PromotedActionCategories property index 3.';

#pragma warning disable AL0432
                actionref("Öffne EK-Rechnungen_Promoted"; "Öffne EK-Rechnungen")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Open Document';
                    ObsoleteTag = '21.4';
                }
#pragma warning restore AL0432
                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
        }
    }

    var
        ININVOICMgt_GC: Codeunit "BET FN IN INVOIC Mgt";
}