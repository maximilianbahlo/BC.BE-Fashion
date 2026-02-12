/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407751 "BET FN EDI Partner Card"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'EDI Partner Card';
    SourceTable = "BET FN EDI Partner";
    Extensible = true;
    Permissions = tabledata "BET FN EDI Ptnr ItemHrchyConv" = r,
                      tabledata "BET FN EDI Ptnr ProdGrConv" = r;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Vendors Assigned"; Rec."No. of Vendors Assigned")
                {
                    Editable = false;
                }
                field("Message Sender Type"; Rec."Message Sender Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37902 Pending - Replaced by enum: use MessageSenderType instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';
                    Visible = false;
                }
                field(MessageSenderType; Rec.MessageSenderType)
                {
                }
                field("Message Sender"; Rec."Message Sender")
                {
                }
                field("No. of Customer Assigned"; Rec."No. of Customer Assigned")
                {
                }
                field("Message Receiver Type"; Rec."Message Receiver Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#37902 Pending - Replace by enum: use MessageReceiverType instead (Removed-On-Version)';
                    ObsoleteTag = '26.0';
                    Visible = false;
                }
                field(MessageReceiverType; Rec.MessageReceiverType)
                {
                }
                field("Message Receiver"; Rec."Message Receiver")
                {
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
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN PRICAT"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN PRICAT"; Rec."Process Type Enum IN PRICAT")
                    {
                    }
                }
                group("Verarbeitung IN PRICAT")
                {
                    Caption = 'Process';
                    field("IN PRICAT no Colour Conversion"; Rec."IN PRICAT no Colour Conversion")
                    {
                        Visible = false;
                    }
                    field("IN PRICAT V.-Col. is int. Col."; Rec."IN PRICAT V.-Col. is int. Col.")
                    {
                    }
                    field("No Check Fields IN PRICAT"; Rec."No Check Fields IN PRICAT")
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
                    field("Process Type IN ORDRSP"; Rec."Process Type IN ORDRSP")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN ORDRSP"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN ORDRSP"; Rec."Process Type Enum IN ORDRSP")
                    {
                        ToolTip = 'Specifies the IN ORDRSP Process Type.';
                    }
                }
                group("Verarbeitung IN ORDRSP")
                {
                    Caption = 'Process';
                    field("IN ORDRSP Create Purch. Order"; Rec."IN ORDRSP Create Purch. Order")
                    {
                    }
                    field("Use Net Price from ORDRSP"; Rec."Use Net Price from ORDRSP")
                    {
                    }
                    field("Use Gr. Sal. Price from ORDRSP"; Rec."Use Gr. Sal. Price from ORDRSP")
                    {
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
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN DESADV"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN DESADV"; Rec."Process Type Enum IN DESADV")
                    {
                        ToolTip = 'Specifies the IN DESADV Process Type.';
                    }
                }
                group("Verarbeitung IN DESADV")
                {
                    Caption = 'Process';
                    field("Fill Del. Qty. From IN DESADV"; Rec."Fill Del. Qty. From IN DESADV")
                    {
                    }
                    field("IN DESADV Cr. Purch. Order"; Rec."IN DESADV Cr. Purch. Order")
                    {
                    }
                    field("IN DESADV Post Whse. Rcpt."; Rec."IN DESADV Post Whse. Rcpt.")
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
                    field("Process Type IN INVOIC"; Rec."Process Type IN INVOIC")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN INVOIC"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN INVOIC"; Rec."Process Type Enum IN INVOIC")
                    {
                        ToolTip = 'Specifies the IN INVOIC Process Type.';
                    }
                }
                group("Verarbeitung IN INVOIC")
                {
                    Caption = 'Process';
                    field("IN INVOIC Use Direct Unit Cost"; Rec."IN INVOIC Use Direct Unit Cost")
                    {
                    }
                    field("IN INVOIC Post Inv./Cr. Memo"; Rec."IN INVOIC Post Inv./Cr. Memo")
                    {
                    }
                    field("IN INVOIC Doc. Type Invoice"; Rec."IN INVOIC Doc. Type Invoice")
                    {
                    }
                    field("IN INVOIC Doc. Type Cr. Memo"; Rec."IN INVOIC Doc. Type Cr. Memo")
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
                    field("Process Type IN ORDERS"; Rec."Process Type IN ORDERS")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN ORDERS"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN ORDERS"; Rec."Process Type Enum IN ORDERS")
                    {
                        ToolTip = 'Specifies the IN ORDERS Process Type.';
                    }
                }
                group("Verarbeitung IN ORDERS")
                {
                    Caption = 'Process';
                    field("Check Availability IN ORDERS"; Rec."Check Availability IN ORDERS")
                    {
                    }
                    field("Use IN ORDERS Prices"; Rec."Use IN ORDERS Prices")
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
                    field("Process Type IN SLSRPT"; Rec."Process Type IN SLSRPT")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN SLSRPT"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN SLSRPT"; Rec."Process Type Enum IN SLSRPT")
                    {
                        ToolTip = 'Specifies the IN SLSRPT Process Type.';
                    }
                }
                group("Verarbeitung IN SLSRPT")
                {
                    Caption = 'Process';
                    field("IN SLSRPT Proccesing Type"; Rec."IN SLSRPT Proccesing Type")
                    {
                    }
                    field("Create Inv. per Sell-to Cust."; Rec."Create Inv. per Sell-to Cust.")
                    {
                    }
                    field("SLSRPT Invoice Posting Date"; Rec."SLSRPT Invoice Posting Date")
                    {
                    }
                    field("Realized Sales Price incl. VAT"; Rec."Realized Sales Price incl. VAT")
                    {
                    }
                    field("Realized Sales Price VAT %"; Rec."Realized Sales Price VAT %")
                    {
                    }
                    field("Return Order Mandatory"; Rec."Return Order Mandatory")
                    {
                    }
                    field("SLSRPT Price Type"; Rec."SLSRPT Price Type")
                    {
                    }
                    field("SLSRPT Price Calculation %"; Rec."SLSRPT Price Calculation %")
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
                    field("Process Type IN INVRPT"; Rec."Process Type IN INVRPT")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#36313 - field replaced by "Process Type Enum IN INVRPT"';
                        ObsoleteTag = '25.4';
                        Visible = false;
                    }
                    field("Process Type Enum IN INVRPT"; Rec."Process Type Enum IN INVRPT")
                    {
                        ToolTip = 'Specifies the IN INVRPT Process Type.';
                    }
                }
                group("Verarbeitung IN INVRPT")
                {
                    Caption = 'Process';
                    field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                    {
                    }
                    field("Transit Location Code Central"; Rec."Transit Location Code Central")
                    {
                    }
                    field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                    {
                    }
                    field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                    {
                    }
                    field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                    {
                    }
                    field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                    {
                    }
                    field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                    {
                    }
                    field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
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
                    field("Create OUT ORDER"; Rec."Create OUT ORDER")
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
                    field("Create OUT SLSRPT"; Rec."Create OUT SLSRPT")
                    {
                    }
                }
                group("Verarbeitung OUT SLSRPT")
                {
                    Caption = 'Process';
                    field("OUT SLSRPT Export Schedule"; Rec."OUT SLSRPT Export Schedule")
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
                    field("Create OUT INVRPT Transfer"; Rec."Create OUT INVRPT Transfer")
                    {
                    }
                    field("Create OUT INVRPT Inventory"; Rec."Create OUT INVRPT Inventory")
                    {
                    }
                    field("Create OUT INVRPT Adjustment"; Rec."Create OUT INVRPT Adjustment")
                    {
                    }
                    field("OUT INVRPT Full Export"; Rec."OUT INVRPT Full Export")
                    {
                    }
                }
                group("Verarbeitung OUT INVRPT")
                {
                    Caption = 'Process';
                    field("OUT INVRPT Export Schedule"; Rec."OUT INVRPT Export Schedule")
                    {
                    }
                    field("Full Export Calc. Schedule"; Rec."Full Export Calc. Schedule")
                    {
                        Editable = Rec."OUT INVRPT Full Export";
                        Enabled = Rec."OUT INVRPT Full Export";
                    }
                    field("OUT INVRPT Tr. Document Type"; Rec."OUT INVRPT Tr. Document Type")
                    {
                    }
                    field("OUT INVRPT Phy. Inv. Doc Type"; Rec."OUT INVRPT Phy. Inv. Doc Type")
                    {
                    }
                    field("OUT INVRPT Adj. Document Type"; Rec."OUT INVRPT Adj. Document Type")
                    {
                    }
                    field("Create OUT INVRPT from Transit"; Rec."Create OUT INVRPT from Transit")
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
                    field("Create OUT PRICAT"; Rec."Create OUT PRICAT")
                    {
                    }
                    field("Additional Partner ID Customer"; Rec."Additional Partner ID Customer")
                    {
                    }
                }
                group("Verarbeitung OUT PRICAT")
                {
                    Caption = 'Process';
                    field("Use Season Conversion"; Rec."Use Season Conversion")
                    {
                    }
                    field("Use Item Hierarchy Conversion"; Rec."Use Item Hierarchy Conversion")
                    {
                    }
                    field("Use Product Group Conversion"; Rec."Use Product Group Conversion")
                    {
                    }
                    field("Purch. Department Mandatory"; Rec."Purch. Department Mandatory")
                    {
                        Visible = false;
                    }
                    field("Sugg. Retail Price Mandatory"; Rec."Sugg. Retail Price Mandatory")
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
                    field("Create OUT ORDRSP"; Rec."Create OUT ORDRSP")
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
                    field("Create OUT DESADV"; Rec."Create OUT DESADV")
                    {
                    }
                }
                group("Verarbeitung OUT DESADV")
                {
                    Caption = 'Process';
                    field("Send Package Data"; Rec."Send Package Data")
                    {
                        ObsoleteState = Pending;
                        ObsoleteReason = '#37778 Pending - replaced by enum: use SendPackageData instead (Removed-On-Version)';
                        ObsoleteTag = '26.0';
                        Visible = false;
                    }
                    field("SendPackageDate"; Rec."SendPackageData")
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
                    field("Create OUT INVOIC for Sls Inv"; Rec."Create OUT INVOIC for Sls Inv")
                    {
                    }
                    field("Create OUT INVOIC for Cr. Memo"; Rec."Create OUT INVOIC for Cr. Memo")
                    {
                    }
                }
                group("Verarbeitung OUT INVOIC")
                {
                    Caption = 'Process';
                    field("Message Receiver Type INVOIC"; Rec."Message Receiver Type INVOIC")
                    {
                    }
                    field("Message Receiver INVOIC"; Rec."Message Receiver INVOIC")
                    {
                    }
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Copy EDI Partner")
            {
                Caption = 'Copy EDI Partner';
                ToolTip = 'Copy EDI Partner';
                Image = Copy;

                trigger OnAction()
                var
                    EDIPartnerMgt_LC: Codeunit "BET FN EDI Partner Mgt";
                begin
                    EDIPartnerMgt_LC.CopyEDIPartner(Rec);
                end;
            }
        }
        area(Navigation)
        {
            group("Order Types (out)")
            {
                Caption = 'Order Types (out)';
                action("Order Types(out)")
                {
                    Caption = 'Order Types (out)';
                    ToolTip = 'Order Types (out)';
                    Image = Category;
                    RunObject = page "BET FN EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
            group(Conversions)
            {
                Caption = 'Conversions';
                action("Item Hierarchy Conversion")
                {
                    Caption = 'Item Hierarchy Conversion';
                    ToolTip = 'Item Hierarchy Conversion';
                    Image = Category;
                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        BETFNItemHrchyConvRecOld: Record "BET FN EDI Ptnr ItemHrchy Conv";
#pragma warning restore AL0432
                        BETFNItemHrchyConvRecNew: Record "BET FN EDI Ptnr ItemHrchyConv";
                        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
                    begin
                        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then begin
                            BETFNItemHrchyConvRecNew.SetRange("EDI Partner Code", Rec.Code); // Apply filter
                            PAGE.Run(PAGE::"BET FN EDI Ptnr ItemHrchyConv", BETFNItemHrchyConvRecNew);
                        end
                        else begin
                            BETFNItemHrchyConvRecOld.SetRange("EDI Partner Code", Rec.Code); // Apply filter
                            PAGE.Run(PAGE::"BET FN EDI Ptnr ItemHrchy Conv", BETFNItemHrchyConvRecOld);
                        end
                    end;
                }
                action("Product Group")
                {
                    Caption = 'Product Group';
                    ToolTip = 'Product Group';
                    Image = Category;
                    trigger OnAction()
                    var
#pragma warning disable AL0432
                        BETFNProdGrConvRecOld: Record "BET FN EDI Ptnr Prod Gr Conv";
#pragma warning restore AL0432
                        BETFNProdGrConvRecNew: Record "BET FN EDI Ptnr ProdGrConv";
                        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
                    begin
                        if BETFNFeatureKeyMgt.IsEDIPtnrAllocTypeEnumEnabled() then begin
                            BETFNProdGrConvRecNew.SetRange("EDI Partner Code", Rec.Code); // Apply filter
                            PAGE.Run(PAGE::"BET FN EDI Ptnr ProdGrConv", BETFNProdGrConvRecNew);
                        end
                        else begin
                            BETFNProdGrConvRecOld.SetRange("EDI Partner Code", Rec.Code); // Apply filter
                            PAGE.Run(PAGE::"BET FN EDI Ptnr Prod Gr Convs", BETFNProdGrConvRecOld);
                        end
                    end;
                }
                action(Season)
                {
                    Caption = 'Season';
                    ToolTip = 'Season';
                    Image = Category;
                    RunObject = page "BET FN EDI Partner Seas Convs";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
            group("Process Types (in)")
            {
                Caption = 'Process Types (in)';
                action("Order Types (IN ORDERS)")
                {
                    Caption = 'Order Types (IN ORDERS)';
                    ToolTip = 'Order Types (IN ORDERS).';
                    Image = Category;
                    RunObject = page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Document Types (IN INVRPT)")
                {
                    Caption = 'Document Types (IN INVRPT)';
                    ToolTip = 'Document Types (IN INVRPT).';
                    Image = Category;
                    RunObject = page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process', Comment = 'Generated from the PromotedActionCategories property index 1.';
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
                actionref("Order Types(out)_Promoted"; "Order Types(out)")
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Process Types (Import)', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref("Order Types (IN ORDERS)_Promoted"; "Order Types (IN ORDERS)")
                {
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