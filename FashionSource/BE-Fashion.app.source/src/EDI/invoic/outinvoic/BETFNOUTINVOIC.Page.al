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
    Extensible = true;
    Permissions = tabledata "BET FN EDI Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Creation Date"; Rec."Creation Date")
                {
                }
                field("Creation Time"; Rec."Creation Time")
                {
                }
                field("File created"; Rec."File created")
                {
                }
                field("File Creation Date"; Rec."File Creation Date")
                {
                }
                field("File Creation Time"; Rec."File Creation Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                }
                field("Source Type"; Rec."Source Type")
                {
                }
                field("Source No."; Rec."Source No.")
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
            }
            group("Header Data 2")
            {
                Caption = 'Header Data 2';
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
            }
            group("Header Data 3")
            {
                Caption = 'Header Data 3';
                field("VAT %"; Rec."VAT %")
                {
                }
                field("Currency Code"; Rec."Currency Code")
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
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
                {
                }
                field("No. of Days for Discount 1"; Rec."No. of Days for Discount 1")
                {
                }
                field("Discount % 1"; Rec."Discount % 1")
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
            }
            group("Header Data 4")
            {
                Caption = 'Header Data 4';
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
                    BETFNEDIMgt.DownloadExportFile(Rec."File Name");
                end;
            }
            action("Reexport to file")
            {
                Caption = 'Re-export to file';
                ToolTip = 'This action will reset the File Created flag re-enabling export to file.';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDISetup: Record "BET FN EDI Setup";
                    BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
                    BETFNOUTEDIMessageMgt: Codeunit "BET FN OUT EDI Message Mgt.";
                    ConfirmManagement: Codeunit "Confirm Management";
                    RecordVariant: Variant;
                    ReExportToFileQst: Label 'This action will reset the File Created flag.\Re-exporting might cause problems.\Do you want to re-enable export to file?';
                begin
                    if not ConfirmManagement.GetResponse(ReExportToFileQst, false) then
                        exit;

                    BETFNHelpersSetup.GetEDISetup(BETFNEDISetup);
                    if BETFNEDISetup."INVOIC Message name" = '' then
                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN EDI Setup", BETFNEDISetup.FieldNo("INVOIC Message name"));

                    RecordVariant := Rec;
                    BETFNOUTEDIMessageMgt.ResetForNewExport(BETFNEDISetup."INVOIC Message name", RecordVariant);
                    Rec := RecordVariant;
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