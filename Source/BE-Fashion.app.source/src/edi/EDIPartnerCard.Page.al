page 5407751 "EDI Partner Card"
{
    // BEDAV BL 18.03.2016 : Aktionen für Umschlüsselungen + OUT PRICAT Erstellung
    // BEDAV BL 24.03.2016 : Feld "Sugg. Retail Price Mandatory" eingeblendet
    // BEDAV BL 05.04.2016 : Gruppe für IN ORDERS eingefügt
    // BEDAV BL 09.05.2016 : OUT INVOIC
    // beterna TSC 21.08.2017 : Felder "Create OUT INVRPT Adjustment","OUT INVRPT Adj. Document Type" eingeblendet

    Caption = 'EDI Partner Card';
    PromotedActionCategories = 'New,Process,Report,Process Types (Export),Process Types (Import),Conversion';
    SourceTable = "EDI Partner";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Vendors Assigned"; "No. of Vendors Assigned")
                {
                    Editable = false;
                }
                field("Message Sender Type"; "Message Sender Type")
                {
                }
                field("Message Sender"; "Message Sender")
                {
                }
                field("No. of Customer Assigned"; "No. of Customer Assigned")
                {
                }
                field("Message Receiver Type"; "Message Receiver Type")
                {
                }
                field("Message Receiver"; "Message Receiver")
                {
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
                    }
                }
                group("Verarbeitung IN PRICAT")
                {
                    Caption = 'Process';
                    field("IN PRICAT no Colour Conversion"; "IN PRICAT no Colour Conversion")
                    {
                        Visible = false;
                    }
                    field("IN PRICAT V.-Col. is int. Col."; "IN PRICAT V.-Col. is int. Col.")
                    {
                    }
                    field("No Check Fields IN PRICAT"; "No Check Fields IN PRICAT")
                    {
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
                    }
                }
                group("Verarbeitung IN ORDRSP")
                {
                    Caption = 'Process';
                    field("IN ORDRSP Create Purch. Order"; "IN ORDRSP Create Purch. Order")
                    {
                    }
                    field("Use Net Price from ORDRSP"; "Use Net Price from ORDRSP")
                    {
                    }
                    field("Use Gr. Sal. Price from ORDRSP"; "Use Gr. Sal. Price from ORDRSP")
                    {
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
                    }
                }
                group("Verarbeitung IN DESADV")
                {
                    Caption = 'Process';
                    field("Fill Del. Qty. From IN DESADV"; "Fill Del. Qty. From IN DESADV")
                    {
                    }
                    field("IN DESADV Cr. Purch. Order"; "IN DESADV Cr. Purch. Order")
                    {
                    }
                    field("IN DESADV Post Whse. Rcpt."; "IN DESADV Post Whse. Rcpt.")
                    {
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
                    }
                }
                group("Verarbeitung IN INVOIC")
                {
                    Caption = 'Process';
                    field("IN INVOIC Use Direct Unit Cost"; "IN INVOIC Use Direct Unit Cost")
                    {
                    }
                    field("IN INVOIC Post Inv./Cr. Memo"; "IN INVOIC Post Inv./Cr. Memo")
                    {
                    }
                    field("IN INVOIC Doc. Type Invoice"; "IN INVOIC Doc. Type Invoice")
                    {
                    }
                    field("IN INVOIC Doc. Type Cr. Memo"; "IN INVOIC Doc. Type Cr. Memo")
                    {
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
                    }
                }
                group("Verarbeitung IN ORDERS")
                {
                    Caption = 'Process';
                    field("Check Availability IN ORDERS"; "Check Availability IN ORDERS")
                    {
                    }
                    field("Use IN ORDERS Prices"; "Use IN ORDERS Prices")
                    {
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
                    }
                }
                group("Verarbeitung IN SLSRPT")
                {
                    Caption = 'Process';
                    field("IN SLSRPT Proccesing Type"; "IN SLSRPT Proccesing Type")
                    {
                    }
                    field("Create Inv. per Sell-to Cust."; "Create Inv. per Sell-to Cust.")
                    {
                    }
                    field("SLSRPT Invoice Posting Date"; "SLSRPT Invoice Posting Date")
                    {
                    }
                    field("Realized Sales Price incl. VAT"; "Realized Sales Price incl. VAT")
                    {
                    }
                    field("Realized Sales Price VAT %"; "Realized Sales Price VAT %")
                    {
                    }
                    field("Return Order Mandatory"; "Return Order Mandatory")
                    {
                    }
                    field("SLSRPT Price Type"; "SLSRPT Price Type")
                    {
                    }
                    field("SLSRPT Price Calculation %"; "SLSRPT Price Calculation %")
                    {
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
                    }
                }
                group("Verarbeitung IN INVRPT")
                {
                    Caption = 'Verarbeitung';
                    field("Transit Location Code Branch"; "Transit Location Code Branch")
                    {
                    }
                    field("Transit Location Code Central"; "Transit Location Code Central")
                    {
                    }
                    field("Post INVRPT Returned Qty Imm."; "Post INVRPT Returned Qty Imm.")
                    {
                    }
                    field("Post INVRPT Inventory Imm."; "Post INVRPT Inventory Imm.")
                    {
                    }
                    field("Allow Lines without Phys. Inv"; "Allow Lines without Phys. Inv")
                    {
                    }
                    field("Multiple INVRPTs allowed"; "Multiple INVRPTs allowed")
                    {
                    }
                    field("Post INVRPT Correction as Sale"; "Post INVRPT Correction as Sale")
                    {
                    }
                    field("Return Order for Invt. Withdr."; "Return Order for Invt. Withdr.")
                    {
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
                    }
                }
                group("Verarbeitung OUT SLSRPT")
                {
                    Caption = 'Process';
                    field("OUT SLSRPT Export Schedule"; "OUT SLSRPT Export Schedule")
                    {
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
                    }
                    field("Create OUT INVRPT Inventory"; "Create OUT INVRPT Inventory")
                    {
                    }
                    field("Create OUT INVRPT Adjustment"; "Create OUT INVRPT Adjustment")
                    {
                    }
                }
                group("Verarbeitung OUT INVRPT")
                {
                    Caption = 'Process';
                    field("OUT INVRPT Export Schedule"; "OUT INVRPT Export Schedule")
                    {
                    }
                    field("OUT INVRPT Tr. Document Type"; "OUT INVRPT Tr. Document Type")
                    {
                    }
                    field("OUT INVRPT Phy. Inv. Doc Type"; "OUT INVRPT Phy. Inv. Doc Type")
                    {
                    }
                    field("OUT INVRPT Adj. Document Type"; "OUT INVRPT Adj. Document Type")
                    {
                    }
                    field("Create OUT INVRPT from Transit"; "Create OUT INVRPT from Transit")
                    {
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
                    }
                    field("Additional Partner ID Customer"; "Additional Partner ID Customer")
                    {
                    }
                }
                group("Verarbeitung OUT PRICAT")
                {
                    Caption = 'Process';
                    field("Use Season Conversion"; "Use Season Conversion")
                    {
                    }
                    field("Use Item Hierarchy Conversion"; "Use Item Hierarchy Conversion")
                    {
                    }
                    field("Use Product Group Conversion"; "Use Product Group Conversion")
                    {
                    }
                    field("Purch. Department Mandatory"; "Purch. Department Mandatory")
                    {
                        Visible = false;
                    }
                    field("Sugg. Retail Price Mandatory"; "Sugg. Retail Price Mandatory")
                    {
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
                    }
                }
                group("Verarbeitung OUT DESADV")
                {
                    Caption = 'Process';
                    field("Send Package Data"; "Send Package Data")
                    {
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
                    }
                    field("Create OUT INVOIC for Cr. Memo"; "Create OUT INVOIC for Cr. Memo")
                    {
                    }
                }
                group("Verarbeitung OUT INVOIC")
                {
                    Caption = 'Process';
                    field("Message Receiver Type INVOIC"; "Message Receiver Type INVOIC")
                    {
                    }
                    field("Message Receiver INVOIC"; "Message Receiver INVOIC")
                    {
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
                Caption = 'Kopiere von EDI Partner';
                Image = Copy;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    EDIPartnerMgt_LC: Codeunit "EDI Partner Mgt.";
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
                    Caption = 'Order Types';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
            group(Conversions)
            {
                Caption = 'Conversions';
                action("Item Hierarchy Conversion")
                {
                    Caption = 'Item Hierarchy Conversion';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category6;
                    RunObject = Page "EDI Partner ItemHirarchy Convs";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action("Product Group")
                {
                    Caption = 'Product Group';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category6;
                    RunObject = Page "EDI Partner Product Grp Convs";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action(Season)
                {
                    Caption = 'Season';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category6;
                    RunObject = Page "EDI Partner Season Conversions";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
            group("Process Types (in)")
            {
                Caption = 'Process Types (in)';
                action("Auftragsarten (IN ORDERS)")
                {
                    Caption = 'Auftragsarten (IN ORDERS)';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "EDI Partner IN ORDERS Types";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
                action("Dokumentenarten (IN INVRPT)")
                {
                    Caption = 'Dokumentenarten (IN INVRPT)';
                    Image = Category;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    RunObject = Page "EDI Partner INVRPT Doc. Types";
                    RunPageLink = "EDI Partner Code" = FIELD(Code);
                }
            }
        }
    }
}

