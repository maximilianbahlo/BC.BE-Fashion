/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079423 "BET FN OUT INVOIC List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'OUT INVOICs';
    CardPageId = "BET FN OUT INVOIC";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN OUT INVOIC Header";
    UsageCategory = Lists;
    Extensible = true;
    Permissions = tabledata "BET FN OUT INVOIC Header" = r;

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
                field("Payment Target Days"; Rec."Payment Target Days")
                {
                }
                field("Payment Target Date"; Rec."Payment Target Date")
                {
                }
                field("Valuta Days"; Rec."Valuta Days")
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
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Selected Lines &Export to file")
                {
                    Caption = 'Selected Lines Export to file';
                    ToolTip = 'Selected Lines Export to file';
                    Image = Export;

                    trigger OnAction()
                    var
                        OUTINVOICHeader_LT: Record "BET FN OUT INVOIC Header";
                        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
                        OUTINVOICMgt_LC: Codeunit "BET FN OUT INVOIC Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        ExportOutInvoicToFileQst: Label 'Should selected OUT INVOICE be exported to file?';
                    begin
                        if ConfirmManagement.GetResponse(ExportOutInvoicToFileQst, false) then begin
                            CurrPage.SetSelectionFilter(OUTINVOICHeader_LT);
                            OUTINVOICHeader_LT.FindSet();
                            repeat
                                OUTINVOICMgt_LC.AddINVOICToGlobalTempRec(OUTINVOICHeader_LT);
                            until OUTINVOICHeader_LT.Next() = 0;
                            OUTINVOICMgt_LC.ExportGlobalTempRecToFile(EDIMgt_LC.CheckSummarizedExportPerReceiverID(Database::"BET FN OUT INVOIC Header"));
                        end;
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Selected Lines &Export to file_Promoted"; "Selected Lines &Export to file")
                {
                }
            }
        }
    }
}