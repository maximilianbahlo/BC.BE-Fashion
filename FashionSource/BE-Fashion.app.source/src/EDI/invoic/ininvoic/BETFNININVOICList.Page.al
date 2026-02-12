/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079491 "BET FN IN INVOIC List"
{

    ApplicationArea = All;
    Caption = 'IN INVOICs';
    CardPageId = "BET FN IN INVOIC";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVOIC Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r,
                      tabledata "BET FN IN INVOIC Header" = r,
                      tabledata "Purchase Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Buy-From Vendor Name (int.)"; Rec."Buy-From Vendor Name (int.)")
                {
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Visible = false;
                }

                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("INVOIC Document Type"; Rec."INVOIC Document Type")
                {
                }
                field("Invoice No."; Rec."Invoice No.")
                {
                }
                field("Invoice Date"; Rec."Invoice Date")
                {
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    ToolTip = 'Specifies the Invoice No. Ref. Credit Memo.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                }
                field("VAT %"; Rec."VAT %")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                }
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                }
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                }
                field("Statement No."; Rec."Statement No.")
                {
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            action("1 - Check &IN INVOIC (Selection)")
            {
                Caption = '1 - Check IN INVOIC (Selection)';
                ToolTip = 'Check IN INVOIC (Selection)';
                Image = Approve;
                ShortcutKey = 'Ctrl+1';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    CheckInInvoiceDocQst: Label 'Check %1 IN INVOIC Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(CheckInInvoiceDocQst, ININVOICHeader_LT.Count()), false) then begin
                        //ININVOICMgt_GC.BatchCheckININVOIC(ININVOICHeader_LT);
                        BETFNEDISetup.Get();
                        BETFNEDISetup.TestField("INVOIC Message name");

                        RecordVariant := ININVOICHeader_LT;
                        BETFNINEDIMessageMgt.Check(BETFNEDISetup."INVOIC Message name", RecordVariant, false);

                        if Rec.Find('=') then;
                    end;
                end;
            }
            action("2 - &Process IN INVOIC (Selection)")
            {
                Caption = '2 - Process IN INVOIC (Selection)';
                ToolTip = '2 - Process IN INVOIC (Selection)';
                Image = New;
                ShortcutKey = 'Ctrl+2';

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    ININVOICHeader_LT: Record "BET FN IN INVOIC Header";
                    BETFNINEDIMessageMgt: Codeunit "BET FN IN EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ProcesInInvoicDocQst: Label 'Do you want to process %1 IN INVOIC Documents?', Comment = '%1';
                    RecordVariant: Variant;
                begin
                    ININVOICHeader_LT.Reset();
                    CurrPage.SetSelectionFilter(ININVOICHeader_LT);
                    if ConfirmManagement.GetResponse(StrSubstNo(ProcesInInvoicDocQst, ININVOICHeader_LT.Count()), false) then begin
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
            action("Open Document")
            {
                Caption = 'Open Document';
                ToolTip = 'Open Document';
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
                actionref("2 - &Process IN INVOIC (Selection)_Promoted"; "2 - &Process IN INVOIC (Selection)")
                {
                }
                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
        }
    }

    var
        ININVOICMgt_GC: Codeunit "BET FN IN INVOIC Mgt";
}