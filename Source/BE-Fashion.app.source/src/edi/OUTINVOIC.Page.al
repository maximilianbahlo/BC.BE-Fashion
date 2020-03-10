page 5079421 "OUT INVOIC"
{
    Caption = 'OUT INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "OUT INVOIC Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field("Creation Time"; "Creation Time")
                {
                }
                field("File created"; "File created")
                {
                }
                field("File Creation Date"; "File Creation Date")
                {
                }
                field("File Creation Time"; "File Creation Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
                field("Source Type"; "Source Type")
                {
                }
                field("Source No."; "Source No.")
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
            }
            part(Control1000000042; "OUT INVOIC Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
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
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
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
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                field("VAT %"; "VAT %")
                {
                }
                field("Currency Code"; "Currency Code")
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
                field("Payment Target Days"; "Payment Target Days")
                {
                }
                field("Payment Target Date"; "Payment Target Date")
                {
                }
                field("Valuta Days"; "Valuta Days")
                {
                }
                field("No. of Days for Discount 1"; "No. of Days for Discount 1")
                {
                }
                field("Discount % 1"; "Discount % 1")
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
            }
            group("Header Data 4")
            {
                Caption = 'Header Data 4';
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
            part("Header Extension"; "OUT INVOIC Header Ext SubPage")
            {
                Caption = 'Header Extension';
                SubPageLink = "No." = FIELD("No.");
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Export to file")
                {
                    Caption = '&Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTINVOICMgt_LC: Codeunit "OUT INVOIC Mgt.";
                        ExportOutInvoicToFileQst: Label 'Should OUT INVOIC %1 be exported to file?', Comment = '%1';
                    begin
                        if Confirm(ExportOutInvoicToFileQst, false, "No.") then begin
                            OUTINVOICMgt_LC.AddINVOICToGlobalTempRec(Rec);
                            OUTINVOICMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
                    end;
                }
            }
        }
    }
}

