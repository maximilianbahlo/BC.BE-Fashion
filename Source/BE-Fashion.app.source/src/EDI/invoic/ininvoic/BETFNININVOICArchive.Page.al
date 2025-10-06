/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079470 "BET FN IN INVOIC Archive"
{

    Caption = 'IN INVOIC Archive';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVOIC Header Arch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "Purch. Cr. Memo Hdr." = r,
                      tabledata "Purch. Inv. Header" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Posted Document No."; Rec."Posted Document No.")
                {
                }
                field("Sum Quantity Difference"; Rec."Sum Quantity Difference")
                {
                }
                field("Sum Amount Difference"; Rec."Sum Amount Difference")
                {
                }
                field("Date Archived"; Rec."Date Archived")
                {
                }
                field("Time Archived"; Rec."Time Archived")
                {
                }
                field("Archived By"; Rec."Archived By")
                {
                }
                field("Version No."; Rec."Version No.")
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
            }
            part(Control1000000042; "BET FN IN INVOIC Archive Subp")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
            }
            group("Header Data 1")
            {
                Caption = 'Header Data 1';
                Editable = false;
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
                    Visible = false;
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    Visible = false;
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    Visible = false;
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    Visible = false;
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                    Visible = false;
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    Visible = false;
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    Visible = false;
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    Visible = false;
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                Editable = false;
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    Visible = false;
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    Visible = false;
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    Visible = false;
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    Visible = false;
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    Visible = false;
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    Visible = false;
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    Visible = false;
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    Visible = false;
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    Visible = false;
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                Editable = false;
                field("VAT %"; Rec."VAT %")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    Visible = false;
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    Visible = false;
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    Visible = false;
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
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    Visible = false;
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    Visible = false;
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    Visible = false;
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    Visible = false;
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    Visible = false;
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    Visible = false;
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    Visible = false;
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    Visible = false;
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    Visible = false;
                }
            }
            group(Sum)
            {
                Caption = 'Sum';
                Editable = false;
                field("Record Key 3"; Rec."Record Key 3")
                {
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                    Visible = false;
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    Visible = false;
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    Visible = false;
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                    Visible = false;
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    Visible = false;
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    Visible = false;
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 1"; Rec."VAT Base Amount VAT % 1")
                {
                    Visible = false;
                }
                field("VAT Base Amount VAT % 2"; Rec."VAT Base Amount VAT % 2")
                {
                    Visible = false;
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Importance = Additional;
                }

                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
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
        area(Navigation)
        {
            group("&IN INVOIC")
            {
                Caption = 'IN INVOIC';
                action("Pre-Assigned Document")
                {
                    Caption = 'Pre-Assigned Document';
                    ToolTip = 'Pre-Assigned Document';
                    Image = PostDocument;

                    trigger OnAction()
                    var
                        PurchCrMHead_LT: Record "Purch. Cr. Memo Hdr.";
                        PurchInvHead_LT: Record "Purch. Inv. Header";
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
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    if Rec."File Name (Archive)" <> '' then
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name (Archive)")
                    else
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