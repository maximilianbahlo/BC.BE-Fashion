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
    UsageCategory = None;
    Caption = 'EDI Partner Card';
    SourceTable = "BET FN EDI Partner";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Vendors Assigned"; Rec."No. of Vendors Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Vendors Assigned.';
                    Editable = false;
                }
                field("Message Sender Type"; Rec."Message Sender Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Sender Type.';
                }
                field("Message Sender"; Rec."Message Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Sender.';
                }
                field("No. of Customer Assigned"; Rec."No. of Customer Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customer Assigned.';
                }
                field("Message Receiver Type"; Rec."Message Receiver Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Receiver Type.';
                }
                field("Message Receiver"; Rec."Message Receiver")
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
                    field("Process Type IN PRICAT"; Rec."Process Type IN PRICAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN PRICAT.';
                    }
                }
                group("Verarbeitung IN PRICAT")
                {
                    Caption = 'Process';
                    field("IN PRICAT no Colour Conversion"; Rec."IN PRICAT no Colour Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if colours are converted to internal colours.';
                        Visible = false;
                    }
                    field("IN PRICAT V.-Col. is int. Col."; Rec."IN PRICAT V.-Col. is int. Col.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the IN PRICAT vendor colour is the internal colour';
                    }
                    field("No Check Fields IN PRICAT"; Rec."No Check Fields IN PRICAT")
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
                    field("Process Type IN ORDRSP"; Rec."Process Type IN ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN ORDRSP.';
                    }
                }
                group("Verarbeitung IN ORDRSP")
                {
                    Caption = 'Process';
                    field("IN ORDRSP Create Purch. Order"; Rec."IN ORDRSP Create Purch. Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if purchase orders will be created based on IN ORDRSP documents.';
                    }
                    field("Use Net Price from ORDRSP"; Rec."Use Net Price from ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the "Net Price" from the IN ORDRSP document will be used as "Direct Unit Cost" for a corresponding purchase order line.';
                    }
                    field("Use Gr. Sal. Price from ORDRSP"; Rec."Use Gr. Sal. Price from ORDRSP")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Gross Sales Price from the IN ORDRSP document will be used.';
                        Visible = false;
                    }
                }
            }
            group("IN DESADV")
            {
                Caption = 'IN DESADV';
                group("Allgemein IN DESADV")
                {
                    Caption = 'General';
                    field("Process Type IN DESADV"; Rec."Process Type IN DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN DESADV.';
                    }
                }
                group("Verarbeitung IN DESADV")
                {
                    Caption = 'Process';
                    field("Fill Del. Qty. From IN DESADV"; Rec."Fill Del. Qty. From IN DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether "Qty. to Receive" in a warehouse receipt is preset with the "Delivery Qty" from the IN DESADV document.';
                    }
                    field("IN DESADV Cr. Purch. Order"; Rec."IN DESADV Cr. Purch. Order")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether purchase orders should be automatically created from IN DESADV documents.';
                    }
                    field("IN DESADV Post Whse. Rcpt."; Rec."IN DESADV Post Whse. Rcpt.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether the warehouse shipment created from IN DESADV documents should be posted when the DESADV document is processed.';
                    }
                }
            }
            group("IN INVOIC")
            {
                Caption = 'IN INVOIC';
                group("Allgemein IN INVOIC")
                {
                    Caption = 'General';
                    field("Process Type IN INVOIC"; Rec."Process Type IN INVOIC")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN INVOIC.';
                    }
                }
                group("Verarbeitung IN INVOIC")
                {
                    Caption = 'Process';
                    field("IN INVOIC Use Direct Unit Cost"; Rec."IN INVOIC Use Direct Unit Cost")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the "Direct Unit Cost" of a purchase invoice line will be preassigned with the "Net Price" of an IN INVOIC line.';
                    }
                    field("IN INVOIC Post Inv./Cr. Memo"; Rec."IN INVOIC Post Inv./Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether purchase invoices/purchase credit memos are automatically posted when the IN INVOIC document is processed..';
                    }
                    field("IN INVOIC Doc. Type Invoice"; Rec."IN INVOIC Doc. Type Invoice")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the three-digit code that the system uses to decide whether to create a purchase invoice or purchase credit memo. This code is included in the IN INVOIC file.';
                    }
                    field("IN INVOIC Doc. Type Cr. Memo"; Rec."IN INVOIC Doc. Type Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the three-digit code that the system uses to decide whether to create a purchase invoice or purchase credit memo. This code is included in the IN INVOIC file..';
                    }
                }
            }
            group("IN ORDERS")
            {
                Caption = 'IN ORDERS';
                group("Allgemein IN ORDERS")
                {
                    Caption = 'General';
                    field("Process Type IN ORDERS"; Rec."Process Type IN ORDERS")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN ORDERS.';
                    }
                }
                group("Verarbeitung IN ORDERS")
                {
                    Caption = 'Process';
                    field("Check Availability IN ORDERS"; Rec."Check Availability IN ORDERS")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies whether an availability check is carried out for the items when the IN ORDER document is processed. The document remains with an error if the quantity is not available.';
                    }
                    field("Use IN ORDERS Prices"; Rec."Use IN ORDERS Prices")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the "Net Price" of the IN ORDER document will be used as a "Unit Price" in the sales order line.';
                    }
                }
            }
            group("IN SLSRPT")
            {
                Caption = 'IN SLSRPT';
                group("Allgemein IN SLSRPT")
                {
                    Caption = 'General';
                    field("Process Type IN SLSRPT"; Rec."Process Type IN SLSRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN SLSRPT.';
                    }
                }
                group("Verarbeitung IN SLSRPT")
                {
                    Caption = 'Process';
                    field("IN SLSRPT Proccesing Type"; Rec."IN SLSRPT Proccesing Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the IN SLSRPT Proccesing Type.';
                    }
                    field("Create Inv. per Sell-to Cust."; Rec."Create Inv. per Sell-to Cust.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if invoices are created per Sell-to Customer.';
                    }
                    field("SLSRPT Invoice Posting Date"; Rec."SLSRPT Invoice Posting Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the date that will be used as "SLSRPT Invoice Posting Date" for all IN SLSRPT documents.';
                    }
                    field("Realized Sales Price incl. VAT"; Rec."Realized Sales Price incl. VAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the "Real. Gross Sales Price" on IN SLSRPT documents includes VAT.';
                    }
                    field("Realized Sales Price VAT %"; Rec."Realized Sales Price VAT %")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the VAT % included in "Real. Gross Sales Price" on IN SLSRPT documents.';
                    }
                    field("Return Order Mandatory"; Rec."Return Order Mandatory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if sales return orders are mandatory.';
                    }
                    field("SLSRPT Price Type"; Rec."SLSRPT Price Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the SLSRPT Price Type.';
                    }
                    field("SLSRPT Price Calculation %"; Rec."SLSRPT Price Calculation %")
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
                    field("Process Type IN INVRPT"; Rec."Process Type IN INVRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Process Type IN INVRPT.';
                    }
                }
                group("Verarbeitung IN INVRPT")
                {
                    Caption = 'Process';
                    field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the transit location code for the shop.';
                    }
                    field("Transit Location Code Central"; Rec."Transit Location Code Central")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the transit location code for the central warehouse.';
                    }
                    field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Returned Qty Imm.';
                    }
                    field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Inventory Imm.';
                    }
                    field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Allow Lines without Phys. Inv.';
                    }
                    field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Multiple INVRPTs allowed.';
                    }
                    field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Post INVRPT Correction as Sale.';
                    }
                    field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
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
                    field("Create OUT ORDER"; Rec."Create OUT ORDER")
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
                    field("Create OUT SLSRPT"; Rec."Create OUT SLSRPT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT SLSRPT-documents should be created.';
                    }
                }
                group("Verarbeitung OUT SLSRPT")
                {
                    Caption = 'Process';
                    field("OUT SLSRPT Export Schedule"; Rec."OUT SLSRPT Export Schedule")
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
                    field("Create OUT INVRPT Transfer"; Rec."Create OUT INVRPT Transfer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Transfer.';
                    }
                    field("Create OUT INVRPT Inventory"; Rec."Create OUT INVRPT Inventory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Inventory.';
                    }
                    field("Create OUT INVRPT Adjustment"; Rec."Create OUT INVRPT Adjustment")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVRPT-Documents are created for Adjustment.';
                    }
                    field("OUT INVRPT Full Export"; Rec."OUT INVRPT Full Export")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the OUT INVRPT Full Export field.';
                    }
                }
                group("Verarbeitung OUT INVRPT")
                {
                    Caption = 'Process';
                    field("OUT INVRPT Export Schedule"; Rec."OUT INVRPT Export Schedule")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Export Schedule.';
                    }
                    field("Full Export Calc. Schedule"; Rec."Full Export Calc. Schedule")
                    {
                        ApplicationArea = All;
                        ToolTip = 'Specifies the value of the Full Export Calc. Schedule field.';
                        Editable = Rec."OUT INVRPT Full Export";
                        Enabled = Rec."OUT INVRPT Full Export";
                    }
                    field("OUT INVRPT Tr. Document Type"; Rec."OUT INVRPT Tr. Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Transfer Document Type.';
                    }
                    field("OUT INVRPT Phy. Inv. Doc Type"; Rec."OUT INVRPT Phy. Inv. Doc Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Physical Inventory Document Type.';
                    }
                    field("OUT INVRPT Adj. Document Type"; Rec."OUT INVRPT Adj. Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the OUT INVRPT Adjustment Document Type.';
                    }
                    field("Create OUT INVRPT from Transit"; Rec."Create OUT INVRPT from Transit")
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
                    field("Create OUT PRICAT"; Rec."Create OUT PRICAT")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT PRICAT-documents should be created.';
                    }
                    field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Additional Partner ID Customer.';
                    }
                }
                group("Verarbeitung OUT PRICAT")
                {
                    Caption = 'Process';
                    field("Use Season Conversion"; Rec."Use Season Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Season Conversion should be used.';
                    }
                    field("Use Item Hierarchy Conversion"; Rec."Use Item Hierarchy Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Item Hierarchy Conversion should be used.';
                    }
                    field("Use Product Group Conversion"; Rec."Use Product Group Conversion")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Product Group Conversion should be used.';
                    }
                    field("Purch. Department Mandatory"; Rec."Purch. Department Mandatory")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if a Purchase Department is mandatory.';
                        Visible = false;
                    }
                    field("Sugg. Retail Price Mandatory"; Rec."Sugg. Retail Price Mandatory")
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
                    field("Create OUT ORDRSP"; Rec."Create OUT ORDRSP")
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
                    field("Create OUT DESADV"; Rec."Create OUT DESADV")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT DESADV-Documents will be created.';
                    }
                }
                group("Verarbeitung OUT DESADV")
                {
                    Caption = 'Process';
                    field("Send Package Data"; Rec."Send Package Data")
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
                    field("Create OUT INVOIC for Sls Inv"; Rec."Create OUT INVOIC for Sls Inv")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVOIC-Documents will befor Sales Invoices.';
                    }
                    field("Create OUT INVOIC for Cr. Memo"; Rec."Create OUT INVOIC for Cr. Memo")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if OUT INVOIC-Documents will be for Sales Credit Memos.';
                    }
                }
                group("Verarbeitung OUT INVOIC")
                {
                    Caption = 'Process';
                    field("Message Receiver Type INVOIC"; Rec."Message Receiver Type INVOIC")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Receiver Type for "INVOIC".';
                    }
                    field("Message Receiver INVOIC"; Rec."Message Receiver INVOIC")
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
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#22607 Pending removal - action will be replaced by new action Copy EDI Partner';
                ObsoleteTag = '21.3';

                trigger OnAction()
                var
                    EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
                begin
                    EDIPartnerMgt_LC.CopyEDIPartner(Rec);
                end;
            }
            action("Copy EDI Partner")
            {
                ApplicationArea = All;
                Caption = 'Copy EDI Partner';
                Tooltip = 'Copy EDI Partner';
                Image = Copy;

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
                ObsoleteState = Pending;
                ObsoleteReason = '#22607 Pending removal - group will be replaced by new group Order Types (out)';
                ObsoleteTag = '21.3';
                action("Order Types")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types';
                    Tooltip = 'Order Types';
                    Image = Category;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22607 Pending removal - action will be replaced by new action Order Types (out)';
                    ObsoleteTag = '21.3';
                    RunObject = Page "BET FN EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
            group("Order Types (out)")
            {
                Caption = 'Order Types (out)';
                action("Order Types(out)")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types (out)';
                    Tooltip = 'Order Types (out)';
                    Image = Category;
                    RunObject = Page "BET FN EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = field(Code);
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
                    RunObject = Page "BET FN EDI Ptnr ItemHrchy Conv";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Product Group")
                {
                    ApplicationArea = All;
                    Caption = 'Product Group';
                    Tooltip = 'Product Group';
                    Image = Category;
                    RunObject = Page "BET FN EDI Ptnr Prod Gr Convs";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action(Season)
                {
                    ApplicationArea = All;
                    Caption = 'Season';
                    Tooltip = 'Season';
                    Image = Category;
                    RunObject = Page "BET FN EDI Partner Seas Convs";
                    RunPageLink = "EDI Partner Code" = field(Code);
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
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Order Types (IN ORDERS)';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Order Types (IN ORDERS)")
                {
                    ApplicationArea = All;
                    Caption = 'Order Types (IN ORDERS)';
                    Tooltip = 'Order Types (IN ORDERS).';
                    Image = Category;
                    RunObject = Page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Dokumentenarten (IN INVRPT)")
                {
                    ApplicationArea = All;
                    Caption = 'Dokumentenarten (IN INVRPT)';
                    Tooltip = 'Dokumentenarten (IN INVRPT)';
                    Image = Category;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Document Types (IN INVRPT)';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Document Types (IN INVRPT)")
                {
                    ApplicationArea = All;
                    Caption = 'Document Types (IN INVRPT)';
                    Tooltip = 'Document Types (IN INVRPT).';
                    Image = Category;
                    RunObject = Page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';
#pragma warning disable AL0432
                actionref("Kopiere von EDI Partner_Promoted"; "Kopiere von EDI Partner")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22607 Pending removal - action will be replaced by new action Copy EDI Partner';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
                actionref("Copy EDI Partner_Promoted"; "Copy EDI Partner")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'Process Types (Export)', Comment = 'Generated from the PromotedActionCategories property index 3.';
#pragma warning disable AL0432
                actionref("Order Types_Promoted"; "Order Types")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22607 Pending removal - action will be replaced by new action Order Types (out)';
                    ObsoleteTag = '21.3';
                }
#pragma warning disable AL0432
                actionref("Order Types(out)_Promoted"; "Order Types(out)")
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Process Types (Import)', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref("Auftragsarten (IN ORDERS)_Promoted"; "Auftragsarten (IN ORDERS)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Order Types (IN ORDERS)';
                    ObsoleteTag = '21.4';
                }
                actionref("Order Types (IN ORDERS)_Promoted"; "Order Types (IN ORDERS)")
                {
                }
                actionref("Dokumentenarten (IN INVRPT)_Promoted"; "Dokumentenarten (IN INVRPT)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Document Types (IN INVRPT)';
                    ObsoleteTag = '21.4';
                }
                actionref("Document Types (IN INVRPT)_Promoted"; "Document Types (IN INVRPT)")
                {
                }
            }
            group(Category_Category6)
            {
                Caption = 'Conversion', Comment = 'Generated from the PromotedActionCategories property index 5.';

                actionref("Item Hierarchy Conversion_Promoted"; "Item Hierarchy Conversion")
                {
                }
                actionref("Product Group_Promoted"; "Product Group")
                {
                }
                actionref(Season_Promoted; Season)
                {
                }
            }
        }
    }
}