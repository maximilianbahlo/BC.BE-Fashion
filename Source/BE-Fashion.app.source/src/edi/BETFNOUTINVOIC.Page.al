/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079421 "BET FN OUT INVOIC"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'OUT INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT INVOIC Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Creation Date"; "Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; "Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Time.';
                }
                field("File created"; "File created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File created.';
                }
                field("File Creation Date"; "File Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Date.';
                }
                field("File Creation Time"; "File Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Creation Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
            }
            part(Control1000000042; "BET FN OUT INVOIC Subpage")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("INVOIC Document Type"; "INVOIC Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the INVOIC Document Type.';
                }
                field("Invoice No."; "Invoice No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No.';
                }
                field("Invoice Date"; "Invoice Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice Date.';
                }
                field("Valuta Date"; "Valuta Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Date.';
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                }
                field("Invoice No. Ref. Credit Memo"; "Invoice No. Ref. Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No. Ref. Credit Memo.';
                }
                field("GLN Customer"; "GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                }
                field("VAT ID Customer"; "VAT ID Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the customer.';
                }
                field("GLN Vendor"; "GLN Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the vendor.';
                }
                field("VAT ID Vendor"; "VAT ID Vendor")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the vendor.';
                }
                field("GLN Consignee"; "GLN Consignee")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the consignee.';
                }
                field("GLN Invoice Recipient"; "GLN Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoice recipient.';
                }
                field("VAT ID Invoice Recipient"; "VAT ID Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the Invoice Recipient.';
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                }
                field("VAT ID Invoicing Party"; "VAT ID Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the invoicing party.';
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                field("Charge Sign 1"; "Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; "Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; "Charge Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; "Charge Sign 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; "Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; "Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; "Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                field("VAT %"; "VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Transport Type Code"; "Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Type Code.';
                }
                field("Means of Transport Type Code"; "Means of Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Means of Transport Type Code.';
                }
                field("Carrier Name"; "Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                }
                field("Shipment Methods INCOTERMS"; "Shipment Methods INCOTERMS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Methods INCOTERMS.';
                }
                field("Payment Target Days"; "Payment Target Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Target Days.';
                }
                field("Payment Target Date"; "Payment Target Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payment Target Date.';
                }
                field("Valuta Days"; "Valuta Days")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Valuta Days.';
                }
                field("No. of Days for Discount 1"; "No. of Days for Discount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 1.';
                }
                field("Discount % 1"; "Discount % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 1.';
                }
                field("Discount Date 1"; "Discount Date 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 1.';
                }
                field("Discount Amount 1"; "Discount Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 1.';
                }
                field("No. of Days for Discount 2"; "No. of Days for Discount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 2.';
                }
                field("Discount % 2"; "Discount % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 2.';
                }
                field("Discount Date 2"; "Discount Date 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 2.';
                }
                field("Discount Amount 2"; "Discount Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 2.';
                }
            }
            group("Header Data 4")
            {
                Caption = 'Header Data 4';
                field("Record Key 3"; "Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Line Amount Sum"; "Line Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum.';
                }
                field("Charge Amount Sum"; "Charge Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum.';
                }
                field("VAT Base Amount"; "VAT Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount.';
                }
                field("VAT Amount Sum"; "VAT Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum.';
                }
                field("Payable Amount"; "Payable Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Payable Amount.';
                }
                field("Discount Base Amount"; "Discount Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Base Amount.';
                }
                field("VAT % 1"; "VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 1.';
                }
                field("Line Amount Sum VAT % 1"; "Line Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 1.';
                }
                field("VAT Amount Sum VAT % 1"; "VAT Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 1.';
                }
                field("Charge Amount Sum VAT % 1"; "Charge Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 1.';
                }
                field("VAT % 2"; "VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 2.';
                }
                field("Line Amount Sum VAT % 2"; "Line Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 2.';
                }
                field("VAT Amount Sum VAT % 2"; "VAT Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 2.';
                }
                field("Charge Amount Sum VAT % 2"; "Charge Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 2.';
                }
                field("Electronic Signature"; "Electronic Signature")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Electronic Signature.';
                }
            }
            part("Header Extension"; "BET FN OUT INVOIC Hdr Ext Subp")
            {
                ApplicationArea = All;
                Caption = 'Header Extension';
                SubPageLink = "No." = FIELD("No.");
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
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Export to file")
                {
                    ApplicationArea = All;
                    Caption = '&Export to file';
                    Tooltip = '&Export to file';
                    Image = Export;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        OUTINVOICMgt_LC: Codeunit "BET FN OUT INVOIC Mgt";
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

