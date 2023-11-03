/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079491 "BET FN IN INVOIC List"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // BEDAV OL CZ 15.01.15 anpassung actions
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVOICs';
    CardPageID = "BET FN IN INVOIC";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVOIC Header";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Buy-From Vendor Name (int.)"; Rec."Buy-From Vendor Name (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-From Vendor Name (internal).';
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("INVOIC Document Type"; Rec."INVOIC Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVOIC Document Type.';
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No.';
                }
                field("Invoice Date"; Rec."Invoice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice Date.';
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No. Ref. Credit Memo.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the customer.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the Invoice Recipient.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the invoicing party.';
                }
                field("VAT %"; Rec."VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 1.';
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 1.';
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Type Code.';
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Means of Transport Type Code.';
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Methods INCOTERMS.';
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 1.';
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 1.';
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 2.';
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 2.';
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 2.';
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 2.';
                }
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Target Days.';
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Target Date.';
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("Statement No."; Rec."Statement No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statement No.';
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum.';
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum.';
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount.';
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum.';
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payable Amount.';
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Base Amount.';
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 1.';
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 1.';
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 1.';
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 1.';
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 2.';
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 2.';
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 2.';
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 2.';
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Electronic Signature.';
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
            action("1 - Check &IN INVOIC (Selection)")
            {
                ApplicationArea = All;
                Caption = '1 - Check IN INVOIC (Selection)';
                Tooltip = 'Check IN INVOIC (Selection)';
                Image = Approve;
                ShortCutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    RecordVariant: Variant;
                    CheckInInvoiceDocQst: Label 'Check %1 IN INVOIC Documents?', Comment = '%1';
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if Confirm(StrSubstNo(CheckInInvoiceDocQst, ININVOICHeader_LT.Count()), false) then begin
                        //ININVOICMgt_GC.BatchCheckININVOIC(ININVOICHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");

                        RecordVariant := ININVOICHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVOIC Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Verarbeite IN INVOIC (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Verarbeite IN INVOIC (Selection)';
                Tooltip = 'Verarbeite IN INVOIC (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22592 Pending removal - action will be replaced by new action 2 - &Process IN INVOIC (Selection)';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    RecordVariant: Variant;
                    ProcesInInvoicDocQst: Label 'Do you want to process %1 IN INVOIC Documents?', Comment = '%1';
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if Confirm(StrSubstNo(ProcesInInvoicDocQst, ININVOICHeader_LT.Count()), false) then begin
                        //ININVOICMgt_GC.BatchProcessInINVOIC(ININVOICHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");
                        RecordVariant := ININVOICHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, false, false);
                    end;
                end;
            }
            action("2 - &Process IN INVOIC (Selection)")
            {
                ApplicationArea = All;
                Caption = '2 - Process IN INVOIC (Selection)';
                ToolTip = '2 - Process IN INVOIC (Selection)';
                Image = New;
                ShortCutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    RecordVariant: Variant;
                    ProcesInInvoicDocQst: Label 'Do you want to process %1 IN INVOIC Documents?', Comment = '%1';
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if Confirm(StrSubstNo(ProcesInInvoicDocQst, ININVOICHeader_LT.Count()), false) then begin
                        //ININVOICMgt_GC.BatchProcessInINVOIC(ININVOICHeader_LT, false);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");
                        RecordVariant := ININVOICHeader_LT;
                        BETFNINEDIMessageMgt.Process(BETFNEDISetup."INVOIC Message name", RecordVariant, true, false, false);
                    end;
                end;
            }
            action("Archive Document manually")
            {
                ApplicationArea = All;
                Caption = 'Archive Document manually';
                Tooltip = 'Archive Document manually';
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
                ApplicationArea = All;
                Caption = 'Open Document';
                Tooltip = 'Open Document';
                Image = OpenJournal;
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22592 Pending removal - action will be replaced by new actionOpen Document';
                ObsoleteTag = '21.3';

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
                ApplicationArea = All;
                Caption = 'Open Document';
                Tooltip = 'Open Document';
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
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("1 - Check &IN INVOIC (Selection)_Promoted"; "1 - Check &IN INVOIC (Selection)")
                {
                }
#pragma warning disable AL0432
                actionref("2 - &Verarbeite IN INVOIC (Selection)_Promoted"; "2 - &Verarbeite IN INVOIC (Selection)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22592 Pending removal - action will be replaced by new action 2 - &Process IN INVOIC (Selection)';
                    ObsoleteTag = '21.3';
                }
#pragma warning disable AL0432
                actionref("2 - &Process IN INVOIC (Selection)_Promoted"; "2 - &Process IN INVOIC (Selection)")
                {
                }
#pragma warning restore AL0432
#pragma warning disable AL0432
                actionref("Öffne EK-Rechnungen_Promoted"; "Öffne EK-Rechnungen")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22592 Pending removal - action will be replaced by new actionOpen Document';
                    ObsoleteTag = '21.3';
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