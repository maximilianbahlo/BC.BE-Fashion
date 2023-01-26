/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079470 "BET FN IN INVOIC Archive"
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
    SourceTable = "BET FN IN INVOIC Header Arch";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                }
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Posted Document No.';
                }
                field("Sum Quantity Difference"; Rec."Sum Quantity Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sum Quantity Difference.';
                }
                field("Sum Amount Difference"; Rec."Sum Amount Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sum Amount Difference.';
                }
                field("Date Archived"; Rec."Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Time Archived"; Rec."Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
                }
                field("Archived By"; Rec."Archived By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has archived the document.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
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
            }
            part(Control1000000042; "BET FN IN INVOIC Archive Subp")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                Editable = false;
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
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Delivery Receipt No.';
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No.';
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Invoice No. Ref. Credit Memo.';
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the customer.';
                    Visible = false;
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the customer.';
                    Visible = false;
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
                    Visible = false;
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
                    Visible = false;
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the Invoice Recipient.';
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN of the invoicing party.';
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT ID of the invoicing party.';
                    Visible = false;
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                Editable = false;
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 1.';
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 1.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 2.';
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 2.';
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 2.';
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Sign 3.';
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Sequence Index 3.';
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge % 3.';
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount 3.';
                    Visible = false;
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                Editable = false;
                field("VAT %"; Rec."VAT %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT %.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transport Type Code.';
                    Visible = false;
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Means of Transport Type Code.';
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Carrier Name.';
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Methods INCOTERMS.';
                    Visible = false;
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
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 1.';
                    Visible = false;
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 1.';
                    Visible = false;
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 1.';
                    Visible = false;
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 1.';
                    Visible = false;
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Days for Discount 2.';
                    Visible = false;
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount % 2.';
                    Visible = false;
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Date 2.';
                    Visible = false;
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount 2.';
                    Visible = false;
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Electronic Signature.';
                    Visible = false;
                }
            }
            group("Sum")
            {
                Caption = 'Sum';
                Editable = false;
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
                    Visible = false;
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount.';
                    Visible = false;
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum.';
                    Visible = false;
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
                    Visible = false;
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 1.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 1.';
                    Visible = false;
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT % 2.';
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Charge Amount Sum VAT % 2.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; Rec."VAT Base Amount VAT % 1")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount VAT % 1.';
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; Rec."VAT Base Amount VAT % 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the VAT Base Amount VAT % 2.';
                    Visible = false;
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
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
        area(navigation)
        {
            group("&IN INVOIC")
            {
                Caption = '&IN INVOIC';
                action("Pre-Assigned Document")
                {
                    ApplicationArea = All;
                    Caption = 'Pre-Assigned Document';
                    Tooltip = 'Pre-Assigned Document';
                    Image = PostDocument;

                    trigger OnAction()
                    var
                        PurchInvHead_LT: Record "Purch. Inv. Header";
                        PurchCrMHead_LT: Record "Purch. Cr. Memo Hdr.";
                    begin
                        case Rec."Document Type" of
                            Rec."Document Type"::Invoice:
                                begin
                                    PurchInvHead_LT.Reset();
                                    PurchInvHead_LT.SetCurrentKey("Pre-Assigned No.");
                                    PurchInvHead_LT.SetRange("Pre-Assigned No.", Rec."Document No.");
                                    Page.RunModal(Page::"Posted Purchase Invoices", PurchInvHead_LT);
                                end;
                            Rec."Document Type"::"Credit Memo":
                                begin
                                    PurchCrMHead_LT.Reset();
                                    PurchCrMHead_LT.SetCurrentKey("Pre-Assigned No.");
                                    PurchCrMHead_LT.SetRange("Pre-Assigned No.", Rec."Document No.");
                                    Page.RunModal(Page::"Posted Purchase Credit Memos", PurchCrMHead_LT);
                                end;
                        end;
                    end;
                }
            }
        }
        area(Processing)
        {
            action(DownloadFile)
            {
                ApplicationArea = All;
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
                Caption = 'Process';

                actionref("Pre-Assigned Document_Promoted"; "Pre-Assigned Document")
                {
                }
            }
        }
    }
}