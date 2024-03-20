/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079421 "BET FN OUT INVOIC"
{

    Caption = 'OUT INVOIC';
    DelayedInsert = true;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN OUT INVOIC Header";
    UsageCategory = None;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                }
                field("Creation Time"; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                }
                field("File created"; Rec."File created")
                {
                    ToolTip = 'Specifies the File created.';
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                    ToolTip = 'Specifies the File Creation Date.';
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                    ToolTip = 'Specifies the File Creation Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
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
            part(Control1000000042; "BET FN OUT INVOIC Subpage")
            {
                Editable = false;
                SubPageLink = "Document No." = field("No.");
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
                }
                field("Delivery Receipt No."; Rec."Delivery Receipt No.")
                {
                    ToolTip = 'Specifies the Delivery Receipt No.';
                }
                field("Customer Order No."; Rec."Customer Order No.")
                {
                    ToolTip = 'Specifies the Customer Order No.';
                }
                field("Invoice No. Ref. Credit Memo"; Rec."Invoice No. Ref. Credit Memo")
                {
                    ToolTip = 'Specifies the Invoice No. Ref. Credit Memo.';
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                    ToolTip = 'Specifies the GLN of the customer.';
                }
                field("VAT ID Customer"; Rec."VAT ID Customer")
                {
                    ToolTip = 'Specifies the VAT ID of the customer.';
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    ToolTip = 'Specifies the GLN of the vendor.';
                }
                field("VAT ID Vendor"; Rec."VAT ID Vendor")
                {
                    ToolTip = 'Specifies the VAT ID of the vendor.';
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                    ToolTip = 'Specifies the GLN of the consignee.';
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                    ToolTip = 'Specifies the GLN of the invoice recipient.';
                }
                field("VAT ID Invoice Recipient"; Rec."VAT ID Invoice Recipient")
                {
                    ToolTip = 'Specifies the VAT ID of the Invoice Recipient.';
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    ToolTip = 'Specifies the GLN of the invoicing party.';
                }
                field("VAT ID Invoicing Party"; Rec."VAT ID Invoicing Party")
                {
                    ToolTip = 'Specifies the VAT ID of the invoicing party.';
                }
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
                field("Charge Sign 1"; Rec."Charge Sign 1")
                {
                    ToolTip = 'Specifies the Charge Sign 1.';
                }
                field("Calculation Sequence Index 1"; Rec."Calculation Sequence Index 1")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 1.';
                }
                field("Charge % 1"; Rec."Charge % 1")
                {
                    ToolTip = 'Specifies the Charge % 1.';
                }
                field("Charge Amount 1"; Rec."Charge Amount 1")
                {
                    ToolTip = 'Specifies the Charge Amount 1.';
                }
                field("Charge Sign 2"; Rec."Charge Sign 2")
                {
                    ToolTip = 'Specifies the Charge Sign 2.';
                }
                field("Calculation Sequence Index 2"; Rec."Calculation Sequence Index 2")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 2.';
                }
                field("Charge % 2"; Rec."Charge % 2")
                {
                    ToolTip = 'Specifies the Charge % 2.';
                }
                field("Charge Amount 2"; Rec."Charge Amount 2")
                {
                    ToolTip = 'Specifies the Charge Amount 2.';
                }
                field("Charge Sign 3"; Rec."Charge Sign 3")
                {
                    ToolTip = 'Specifies the Charge Sign 3.';
                }
                field("Calculation Sequence Index 3"; Rec."Calculation Sequence Index 3")
                {
                    ToolTip = 'Specifies the Calculation Sequence Index 3.';
                }
                field("Charge % 3"; Rec."Charge % 3")
                {
                    ToolTip = 'Specifies the Charge % 3.';
                }
                field("Charge Amount 3"; Rec."Charge Amount 3")
                {
                    ToolTip = 'Specifies the Charge Amount 3.';
                }
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                field("VAT %"; Rec."VAT %")
                {
                    ToolTip = 'Specifies the VAT %.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
                field("Transport Type Code"; Rec."Transport Type Code")
                {
                    ToolTip = 'Specifies the Transport Type Code.';
                }
                field("Means of Transport Type Code"; Rec."Means of Transport Type Code")
                {
                    ToolTip = 'Specifies the Means of Transport Type Code.';
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    ToolTip = 'Specifies the Carrier Name.';
                }
                field("Shipment Methods INCOTERMS"; Rec."Shipment Methods INCOTERMS")
                {
                    ToolTip = 'Specifies the Shipment Methods INCOTERMS.';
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
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                    ToolTip = 'Specifies the number of Days for Discount 1.';
                }
                field("Discount % 1"; Rec."Discount % 1")
                {
                    ToolTip = 'Specifies the Discount % 1.';
                }
                field("Discount Date 1"; Rec."Discount Date 1")
                {
                    ToolTip = 'Specifies the Discount Date 1.';
                }
                field("Discount Amount 1"; Rec."Discount Amount 1")
                {
                    ToolTip = 'Specifies the Discount Amount 1.';
                }
                field("No. of Days for Discount 2"; Rec."No. of Days for Discount 2")
                {
                    ToolTip = 'Specifies the number of Days for Discount 2.';
                }
                field("Discount % 2"; Rec."Discount % 2")
                {
                    ToolTip = 'Specifies the Discount % 2.';
                }
                field("Discount Date 2"; Rec."Discount Date 2")
                {
                    ToolTip = 'Specifies the Discount Date 2.';
                }
                field("Discount Amount 2"; Rec."Discount Amount 2")
                {
                    ToolTip = 'Specifies the Discount Amount 2.';
                }
            }
            group("Header Data 4")
            {
                Caption = 'Header Data 4';
                field("Record Key 3"; Rec."Record Key 3")
                {
                    ToolTip = 'Specifies the Record Key 3.';
                }
                field("Line Amount Sum"; Rec."Line Amount Sum")
                {
                    ToolTip = 'Specifies the Line Amount Sum.';
                }
                field("Charge Amount Sum"; Rec."Charge Amount Sum")
                {
                    ToolTip = 'Specifies the Charge Amount Sum.';
                }
                field("VAT Base Amount"; Rec."VAT Base Amount")
                {
                    ToolTip = 'Specifies the VAT Base Amount.';
                }
                field("VAT Amount Sum"; Rec."VAT Amount Sum")
                {
                    ToolTip = 'Specifies the VAT Amount Sum.';
                }
                field("Payable Amount"; Rec."Payable Amount")
                {
                    ToolTip = 'Specifies the Payable Amount.';
                }
                field("Discount Base Amount"; Rec."Discount Base Amount")
                {
                    ToolTip = 'Specifies the Discount Base Amount.';
                }
                field("VAT % 1"; Rec."VAT % 1")
                {
                    ToolTip = 'Specifies the VAT % 1.';
                }
                field("Line Amount Sum VAT % 1"; Rec."Line Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the Line Amount Sum VAT % 1.';
                }
                field("VAT Amount Sum VAT % 1"; Rec."VAT Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the VAT Amount Sum VAT % 1.';
                }
                field("Charge Amount Sum VAT % 1"; Rec."Charge Amount Sum VAT % 1")
                {
                    ToolTip = 'Specifies the Charge Amount Sum VAT % 1.';
                }
                field("VAT % 2"; Rec."VAT % 2")
                {
                    ToolTip = 'Specifies the VAT % 2.';
                }
                field("Line Amount Sum VAT % 2"; Rec."Line Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the Line Amount Sum VAT % 2.';
                }
                field("VAT Amount Sum VAT % 2"; Rec."VAT Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the VAT Amount Sum VAT % 2.';
                }
                field("Charge Amount Sum VAT % 2"; Rec."Charge Amount Sum VAT % 2")
                {
                    ToolTip = 'Specifies the Charge Amount Sum VAT % 2.';
                }
                field("Electronic Signature"; Rec."Electronic Signature")
                {
                    ToolTip = 'Specifies the Electronic Signature.';
                }
            }
            part("Header Extension"; "BET FN OUT INVOIC Hdr Ext Subp")
            {
                Caption = 'Header Extension';
                SubPageLink = "No." = field("No.");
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
            group("F&unctions")
            {
                Caption = 'Functions';
                action("&Export to file")
                {
                    Caption = 'Export to file';
                    ToolTip = 'Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTINVOICMgt_LC: Codeunit "BET FN OUT INVOIC Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutInvoicToFileQst: Label 'Should OUT INVOIC %1 be exported to file?', Comment = '%1';
                    begin
                        if ConfirmManagement.GetResponse(StrSubstNo(ExportOutInvoicToFileQst, Rec."No."), false) then begin
                            OUTINVOICMgt_LC.AddINVOICToGlobalTempRec(Rec);
                            OUTINVOICMgt_LC.ExportGlobalTempRecToFile(true);
                        end;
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
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name", Rec."ID Receiver");
                end;
            }
            action("Reexport to file")
            {
                Caption = 'Re-export to file';
                ToolTip = 'This action will reset the File Created flag re-enabling export to file.';
                Image = Export;

                trigger OnAction()
                var
                    BETFNOUTINVOICMgt: Codeunit "BET FN OUT INVOIC Mgt";
                    ConfirmManagement: Codeunit "Confirm Management";
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        BETFNOUTINVOICMgt.ReExportToFile(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Export to file_Promoted"; "&Export to file")
                {
                }
                actionref(DownloadFile_Promoted; DownloadFile)
                {
                }
                actionref(ReexportToFile_Promoted; "Reexport to file")
                {
                }
            }
        }
    }
}