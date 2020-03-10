page 5079470 "IN INVOIC Archive"
{
    // BEDAV SK 26.03.12 BTE V.15: Neu Felder 2047, 3017, 3018
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVOIC Archive';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN INVOIC Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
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
                field("Date Archived"; "Date Archived")
                {
                }
                field("Time Archived"; "Time Archived")
                {
                }
                field("Archived By"; "Archived By")
                {
                }
                field("Version No."; "Version No.")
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
            part(Control1000000042; "IN INVOIC Archive Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                Editable = false;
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
                Editable = false;
                field("Record Key 3"; "Record Key 3")
                {
                }
                field("Line Amount Sum"; "Line Amount Sum")
                {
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
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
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
        area(navigation)
        {
            group("&IN INVOIC")
            {
                Caption = '&IN INVOIC';
                action("Pre-Assigned Document")
                {
                    Caption = 'Pre-Assigned Document';
                    Image = PostDocument;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PurchInvHead_LT: Record "Purch. Inv. Header";
                        PurchCrMHead_LT: Record "Purch. Cr. Memo Hdr.";
                    begin
                        case "Document Type" of
                            "Document Type"::Invoice:
                                begin
                                    PurchInvHead_LT.Reset();
                                    PurchInvHead_LT.SetCurrentKey("Pre-Assigned No.");
                                    PurchInvHead_LT.SetRange("Pre-Assigned No.", "Document No.");
                                    Page.RunModal(Page::"Posted Purchase Invoices", PurchInvHead_LT);
                                end;
                            "Document Type"::"Credit Memo":
                                begin
                                    PurchCrMHead_LT.Reset();
                                    PurchCrMHead_LT.SetCurrentKey("Pre-Assigned No.");
                                    PurchCrMHead_LT.SetRange("Pre-Assigned No.", "Document No.");
                                    Page.RunModal(Page::"Posted Purchase Credit Memos", PurchCrMHead_LT);
                                end;
                        end;
                    end;
                }
            }
        }
    }
}

