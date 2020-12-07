/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407751 "BET FN EDI Partner Card"
{
    // BEDAV BL 18.03.2016 : Aktionen für Umschlüsselungen + OUT PRICAT Erstellung
    // BEDAV BL 24.03.2016 : Feld "Sugg. Retail Price Mandatory" eingeblendet
    // BEDAV BL 05.04.2016 : Gruppe für IN ORDERS eingefügt
    // BEDAV BL 09.05.2016 : OUT INVOIC
    // beterna TSC 21.08.2017 : Felder "Create OUT INVRPT Adjustment","OUT INVRPT Adj. Document Type" eingeblendet

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'EDI Partner Card';
    PromotedActionCategories = 'New,Process,Report,Process Types (Export),Process Types (Import),Conversion';
    SourceTable = "BET FN EDI Partner";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Vendors Assigned"; "No. of Vendors Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Vendors Assigned.';
                    Editable = false;
                }
                field("Message Sender Type"; "Message Sender Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Sender Type.';
                }
                field("Message Sender"; "Message Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Sender.';
                }
                field("No. of Customer Assigned"; "No. of Customer Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customer Assigned.';
                }
                field("Message Receiver Type"; "Message Receiver Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Receiver Type.';
                }
                field("Message Receiver"; "Message Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Receiver.';
                }
            }
            group("IN PRICAT")
            {
                Caption = 'IN PRICAT';
                group("Allgemein IN PRICAT")
                {
                    Caption = 'General';
                    field("Process Type IN PRICAT"; "Process Type IN PRICAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN PRICAT.';
                    }
                }
                group("Verarbeitung IN PRICAT")
                {
                    Caption = 'Process';
                    field("IN PRICAT no Colour Conversion"; "IN PRICAT no Colour Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if colours are converted to internal colours.';
                        Visible = false;
                    }
                    field("IN PRICAT V.-Col. is int. Col."; "IN PRICAT V.-Col. is int. Col.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the IN PRICAT vendor colour is the internal colour';
                    }
                    field("No Check Fields IN PRICAT"; "No Check Fields IN PRICAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the mandatory fields will be checked in IN PRICAT-documents.';
                    }
                }
            }
            group("IN ORDRSP")
            {
                Caption = 'IN ORDRSP';
                group("Allgemein IN ORDRSP")
                {
                    Caption = 'General';
                    field("Process Type IN ORDRSP"; "Process Type IN ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN ORDRSP.';
                    }
                }
                group("Verarbeitung IN ORDRSP")
                {
                    Caption = 'Process';
                    field("IN ORDRSP Create Purch. Order"; "IN ORDRSP Create Purch. Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN ORDRSP Create Purch. Order.';
                    }
                    field("Use Net Price from ORDRSP"; "Use Net Price from ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Use Net Price from ORDRSP.';
                    }
                    field("Use Gr. Sal. Price from ORDRSP"; "Use Gr. Sal. Price from ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Use Gr. Sal. Price from ORDRSP.';
                        Visible = true;
                    }
                }
            }
            group("IN DESADV")
            {
                Caption = 'IN DESADV';
                group("Allgemein IN DESADV")
                {
                    Caption = 'General';
                    field("Process Type IN DESADV"; "Process Type IN DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN DESADV.';
                    }
                }
                group("Verarbeitung IN DESADV")
                {
                    Caption = 'Process';
                    field("Fill Del. Qty. From IN DESADV"; "Fill Del. Qty. From IN DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Fill Del. Qty. From IN DESADV.';
                    }
                    field("IN DESADV Cr. Purch. Order"; "IN DESADV Cr. Purch. Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN DESADV Cr. Purch. Order.';
                    }
                    field("IN DESADV Post Whse. Rcpt."; "IN DESADV Post Whse. Rcpt.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN DESADV Post Whse. Rcpt.';
                    }
                }
            }
            group("IN INVOIC")
            {
                Caption = 'IN INVOIC';
                group("Allgemein IN INVOIC")
                {
                    Caption = 'General';
                    field("Process Type IN INVOIC"; "Process Type IN INVOIC")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN INVOIC.';
                    }
                }
                group("Verarbeitung IN INVOIC")
                {
                    Caption = 'Process';
                    field("IN INVOIC Use Direct Unit Cost"; "IN INVOIC Use Direct Unit Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN INVOIC Use Direct Unit Cost.';
                    }
                    field("IN INVOIC Post Inv./Cr. Memo"; "IN INVOIC Post Inv./Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN INVOIC Post Inv./Cr. Memo.';
                    }
                    field("IN INVOIC Doc. Type Invoice"; "IN INVOIC Doc. Type Invoice")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN INVOIC Doc. Type Invoice.';
                    }
                    field("IN INVOIC Doc. Type Cr. Memo"; "IN INVOIC Doc. Type Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN INVOIC Doc. Type Cr. Memo.';
                    }
                }
            }
            group("IN ORDERS")
            {
                Caption = 'IN ORDERS';
                group("Allgemein IN ORDERS")
                {
                    Caption = 'General';
                    field("Process Type IN ORDERS"; "Process Type IN ORDERS")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN ORDERS.';
                    }
                }
                group("Verarbeitung IN ORDERS")
                {
                    Caption = 'Process';
                    field("Check Availability IN ORDERS"; "Check Availability IN ORDERS")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Check Availability IN ORDERS.';
                    }
                    field("Use IN ORDERS Prices"; "Use IN ORDERS Prices")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Use IN ORDERS Prices.';
                    }
                }
            }
            group("IN SLSRPT")
            {
                Caption = 'IN SLSRPT';
                group("Allgemein IN SLSRPT")
                {
                    Caption = 'General';
                    field("Process Type IN SLSRPT"; "Process Type IN SLSRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN SLSRPT.';
                    }
                }
                group("Verarbeitung IN SLSRPT")
                {
                    Caption = 'Process';
                    field("IN SLSRPT Proccesing Type"; "IN SLSRPT Proccesing Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN SLSRPT Proccesing Type.';
                    }
                    field("Create Inv. per Sell-to Cust."; "Create Inv. per Sell-to Cust.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if invoices are created per Sell-to Customer.';
                    }
                    field("SLSRPT Invoice Posting Date"; "SLSRPT Invoice Posting Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the SLSRPT Invoice Posting Date.';
                    }
                    field("Realized Sales Price incl. VAT"; "Realized Sales Price incl. VAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Realized Sales Price incl. VAT.';
                    }
                    field("Realized Sales Price VAT %"; "Realized Sales Price VAT %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Realized Sales Price VAT %.';
                    }
                    field("Return Order Mandatory"; "Return Order Mandatory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Return Order Mandatory.';
                    }
                    field("SLSRPT Price Type"; "SLSRPT Price Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the SLSRPT Price Type.';
                    }
                    field("SLSRPT Price Calculation %"; "SLSRPT Price Calculation %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the SLSRPT Price Calculation %.';
                    }
                }
            }
            group("IN INVRPT")
            {
                Caption = 'IN INVRPT';
                group("Allgemein IN INVPRT")
                {
                    Caption = 'General';
                    field("Process Type IN INVRPT"; "Process Type IN INVRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN INVRPT.';
                    }
                }
                group("Verarbeitung IN INVRPT")
                {
                    Caption = 'Verarbeitung';
                    field("Transit Location Code Branch"; "Transit Location Code Branch")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Transit Location Code Branch.';
                    }
                    field("Transit Location Code Central"; "Transit Location Code Central")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Transit Location Code Central.';
                    }
                    field("Post INVRPT Returned Qty Imm."; "Post INVRPT Returned Qty Imm.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Returned Qty Imm.';
                    }
                    field("Post INVRPT Inventory Imm."; "Post INVRPT Inventory Imm.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Inventory Imm.';
                    }
                    field("Allow Lines without Phys. Inv"; "Allow Lines without Phys. Inv")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Allow Lines without Phys. Inv.';
                    }
                    field("Multiple INVRPTs allowed"; "Multiple INVRPTs allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Multiple INVRPTs allowed.';
                    }
                    field("Post INVRPT Correction as Sale"; "Post INVRPT Correction as Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Correction as Sale.';
                    }
                    field("Return Order for Invt. Withdr."; "Return Order for Invt. Withdr.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Return Order for Invt. Withdr.';
                    }
                }
            }
            group("OUT ORDER")
            {
                Caption = 'OUT ORDER';
                group("Allgemein OUT ORDER")
                {
                    Caption = 'General';
                    field("Create OUT ORDER"; "Create OUT ORDER")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT ORDER-documents should be created.';
                    }
                }
                group("Verarbeitung OUT ORDER")
                {
                    Caption = 'Process';
                }
            }
            group("OUT SLSRPT")
            {
                Caption = 'OUT SLSRPT';
                group("Allgemein OUT SLSRPT")
                {
                    Caption = 'General';
                    field("Create OUT SLSRPT"; "Create OUT SLSRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT SLSRPT-documents should be created.';
                    }
                }
                group("Verarbeitung OUT SLSRPT")
                {
                    Caption = 'Process';
                    field("OUT SLSRPT Export Schedule"; "OUT SLSRPT Export Schedule")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT SLSRPT Export Schedule.';
                    }
                }
            }
            group("OUT INVRPT")
            {
                Caption = 'OUT INVRPT';
                group("Allgemein OUT INVRPT")
                {
                    Caption = 'General';
                    field("Create OUT INVRPT Transfer"; "Create OUT INVRPT Transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Transfer.';
                    }
                    field("Create OUT INVRPT Inventory"; "Create OUT INVRPT Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Inventory.';
                    }
                    field("Create OUT INVRPT Adjustment"; "Create OUT INVRPT Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Adjustment.';
                    }
                }
                group("Verarbeitung OUT INVRPT")
                {
                    Caption = 'Process';
                    field("OUT INVRPT Export Schedule"; "OUT INVRPT Export Schedule")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Export Schedule.';
                    }
                    field("OUT INVRPT Tr. Document Type"; "OUT INVRPT Tr. Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Transfer Document Type.';
                    }
                    field("OUT INVRPT Phy. Inv. Doc Type"; "OUT INVRPT Phy. Inv. Doc Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Physical Inventory Document Type.';
                    }
                    field("OUT INVRPT Adj. Document Type"; "OUT INVRPT Adj. Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Adjustment Document Type.';
                    }
                    field("Create OUT INVRPT from Transit"; "Create OUT INVRPT from Transit")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents will be created from Transit postings.';
                    }
                }
            }
            group("OUT PRICAT")
            {
                Caption = 'OUT PRICAT';
                group("Allgemein OUT PRICAT")
                {
                    Caption = 'General';
                    field("Create OUT PRICAT"; "Create OUT PRICAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT PRICAT-documents should be created.';
                    }
                    field("Additional Partner ID Customer"; "Additional Partner ID Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Additional Partner ID Customer.';
                    }
                }
                group("Verarbeitung OUT PRICAT")
                {
                    Caption = 'Process';
                    field("Use Season Conversion"; "Use Season Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Season Conversion should be used.';
                    }
                    field("Use Item Hierarchy Conversion"; "Use Item Hierarchy Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Item Hierarchy Conversion should be used.';
                    }
                    field("Use Product Group Conversion"; "Use Product Group Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Product Group Conversion should be used.';
                    }
                    field("Purch. Department Mandatory"; "Purch. Department Mandatory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a Purchase Department is mandatory.';
                        Visible = false;
                    }
                    field("Sugg. Retail Price Mandatory"; "Sugg. Retail Price Mandatory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a Suggested Retail Price is mandatory.';
                    }
                }
            }
            group("OUT ORDRSP")
            {
                Caption = 'OUT ORDRSP';
                group("Allgemein OUT ORDRSP")
                {
                    Caption = 'General';
                    field("Create OUT ORDRSP"; "Create OUT ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if create OUT ORDRSP.';
                    }
                }
            }
            group("OUT DESADV")
            {
                Caption = 'OUT DESADV';
                group("Allgemein OUT DESADV")
                {
                    Caption = 'General';
                    field("Create OUT DESADV"; "Create OUT DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT DESADV-Documents will be created.';
                    }
                }
                group("Verarbeitung OUT DESADV")
                {
                    Caption = 'Process';
                    field("Send Package Data"; "Send Package Data")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the package data should be sent.';
                    }
                }
            }
            group("OUT INVOIC")
            {
                Caption = 'OUT INVOIC';
                group("Allgemein OUT INVOIC")
                {
                    Caption = 'General';
                    field("Create OUT INVOIC for Sls Inv"; "Create OUT INVOIC for Sls Inv")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVOIC-Documents will befor Sales Invoices.';
                    }
                    field("Create OUT INVOIC for Cr. Memo"; "Create OUT INVOIC for Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVOIC-Documents will be for Sales Credit Memos.';
                    }
                }
                group("Verarbeitung OUT INVOIC")
                {
                    Caption = 'Process';
                    field("Message Receiver Type INVOIC"; "Message Receiver Type INVOIC")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Receiver Type for "INVOIC".';
                    }
                    field("Message Receiver INVOIC"; "Message Receiver INVOIC")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Receiver for "INVOIC".';
                    }
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Kopiere von EDI Partner")
            {
                ApplicationArea = All;
                Caption = 'Kopiere von EDI Partner';
                Tooltip = 'Kopiere von EDI Partner';
                Image = Copy;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
                begin
                    EDIPartnerMgt_LC.CopyEDIPartner(Rec);
                end;
            }
        }
        area(navigation)
        {
            group("Verarbeitungsarten (ausgehend)")
            {
                Caption = 'Verarbeitungsarten (ausgehend)';
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
            group(Conversions)
            {
                Caption = 'Conversions';
                action("Item Hierarchy Conversion")
                {
                    ApplicationArea = All;
                    Caption = 'Item Hierarchy Conversion';
                    Tooltip = 'Item Hierarchy Conversion';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category6;
                    RunObject = Page "BET FN EDI Ptnr ItemHrchy Conv";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action("Product Group")
                {
                    ApplicationArea = All;
                    Caption = 'Product Group';
                    Tooltip = 'Product Group';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category6;
                    RunObject = Page "BET FN EDI Ptnr Prod Gr Convs";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action(Season)
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Tooltip = 'Season';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category6;
                    RunObject = Page "BET FN EDI Partner Seas Convs";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
            group("Process Types (in)")
            {
                Caption = 'Process Types (in)';
                action("Auftragsarten (IN ORDERS)")
                {
                    ApplicationArea = All;
                    Caption = 'Auftragsarten (IN ORDERS)';
                    Tooltip = 'Auftragsarten (IN ORDERS)';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action("Dokumentenarten (IN INVRPT)")
                {
                    ApplicationArea = All;
                    Caption = 'Dokumentenarten (IN INVRPT)';
                    Tooltip = 'Dokumentenarten (IN INVRPT)';
                    Image = Category;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
        }
    }
}

