/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079484 "BET FN IN INVOIC Archive List"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVOIC Archive List';
    CardPageID = "BET FN IN INVOIC Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVOIC Header Arch";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Date Archived"; "Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Time Archived"; "Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
                }
                field("Archived By"; "Archived By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has archived the document.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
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
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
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
                    Visible = false;
                }
                field("Delivery Receipt No."; "Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                    Visible = false;
                }
                field("Customer Order No."; "Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; "Invoice No. Ref. Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No. Ref. Credit Memo.';
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
                field("GLN Invoicing Party"; "GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; "VAT ID Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the invoicing party.';
                    Visible = false;
                }
                field("VAT %"; "VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("No. of Days for Discount 1"; "No. of Days for Discount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 1.';
                    Visible = false;
                }
                field("Discount % 1"; "Discount % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 1.';
                    Visible = false;
                }
                field("Transport Type Code"; "Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Type Code.';
                    Visible = false;
                }
                field("Means of Transport Type Code"; "Means of Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Means of Transport Type Code.';
                    Visible = false;
                }
                field("Carrier Name"; "Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; "Shipment Methods INCOTERMS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Methods INCOTERMS.';
                    Visible = false;
                }
                field("Charge Sign 1"; "Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; "Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                    Visible = false;
                }
                field("Charge % 1"; "Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Charge % 2"; "Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                    Visible = false;
                }
                field("Charge Amount 2"; "Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                    Visible = false;
                }
                field("Charge Sign 3"; "Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; "Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                    Visible = false;
                }
                field("Charge % 3"; "Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                    Visible = false;
                }
                field("Charge Amount 3"; "Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                    Visible = false;
                }
                field("Discount Date 1"; "Discount Date 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 1.';
                    Visible = false;
                }
                field("Discount Amount 1"; "Discount Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 1.';
                    Visible = false;
                }
                field("No. of Days for Discount 2"; "No. of Days for Discount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 2.';
                    Visible = false;
                }
                field("Discount % 2"; "Discount % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 2.';
                    Visible = false;
                }
                field("Discount Date 2"; "Discount Date 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 2.';
                    Visible = false;
                }
                field("Discount Amount 2"; "Discount Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 2.';
                    Visible = false;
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
                field("Statement No."; "Statement No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Statement No.';
                }
                field("Record Key 3"; "Record Key 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 3.';
                }
                field("Line Amount Sum"; "Line Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum.';
                    Visible = false;
                }
                field("Charge Amount Sum"; "Charge Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum.';
                    Visible = false;
                }
                field("VAT Base Amount"; "VAT Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount.';
                    Visible = false;
                }
                field("VAT Amount Sum"; "VAT Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum.';
                    Visible = false;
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
                    Visible = false;
                }
                field("VAT % 1"; "VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 1.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; "Line Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; "VAT Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; "Charge Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT % 2"; "VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 2.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; "Line Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; "VAT Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; "Charge Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("Electronic Signature"; "Electronic Signature")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Electronic Signature.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; "VAT Base Amount VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount VAT % 1.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; "VAT Base Amount VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount VAT % 2.';
                    Visible = false;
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
    }
}

