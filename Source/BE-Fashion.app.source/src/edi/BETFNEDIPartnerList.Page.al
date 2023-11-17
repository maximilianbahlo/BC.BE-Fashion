/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407750 "BET FN EDI Partner List"
{
    // BEDAV BL 10.03.2016 : Aktionen für Umschlüsselungen
    // BEDAV BL 05.04.2016 : Aktion "Auftragsarten (IN ORDERS)"

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'EDI Partners';
    CardPageId = "BET FN EDI Partner Card";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN EDI Partner";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Vendors Assigned"; Rec."No. of Vendors Assigned")
                {
                    ToolTip = 'Specifies the number of Vendors Assigned.';
                }
                field("No. of Customer Assigned"; Rec."No. of Customer Assigned")
                {
                    ToolTip = 'Specifies the number of Customer Assigned.';
                }
                field("Process Type IN PRICAT"; Rec."Process Type IN PRICAT")
                {
                    ToolTip = 'Specifies the IN PRICAT Process Type.';
                }
                field("Process Type IN ORDRSP"; Rec."Process Type IN ORDRSP")
                {
                    ToolTip = 'Specifies the IN ORDRSP Process Type.';
                }
                field("Process Type IN DESADV"; Rec."Process Type IN DESADV")
                {
                    ToolTip = 'Specifies the IN DESADV Process Type.';
                }
                field("Process Type IN INVOIC"; Rec."Process Type IN INVOIC")
                {
                    ToolTip = 'Specifies the IN INVOIC Process Type.';
                }
                field("Message Sender Type"; Rec."Message Sender Type")
                {
                    ToolTip = 'Specifies the Message Sender Type.';
                }
                field("Message Sender"; Rec."Message Sender")
                {
                    ToolTip = 'Specifies the Message Sender.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Verarbeitungsarten (ausgehend)")
            {
                Caption = 'Verarbeitungsarten (ausgehend)';
                ObsoleteState = Pending;
                ObsoleteReason = '#22608 Pending removal - group will be replaced by new group Order Types (out)';
                ObsoleteTag = '21.3';
                action("Order Types")
                {
                    Caption = 'Order Types';
                    ToolTip = 'Order Types';
                    Image = Category;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Order Types (out)';
                    ObsoleteTag = '21.3';
                    RunObject = page "BET FN EDI Partner Order Type";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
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
                    RunObject = page "BET FN EDI Ptnr ItemHrchy Conv";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Product Group")
                {
                    Caption = 'Product Group';
                    ToolTip = 'Product Group';
                    Image = Category;
                    RunObject = page "BET FN EDI Ptnr Prod Gr Convs";
                    RunPageLink = "EDI Partner Code" = field(Code);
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
                action("Auftragsarten (IN ORDERS)")
                {
                    Caption = 'Auftragsarten (IN ORDERS)';
                    ToolTip = 'Process Types (IN ORDERS)';
                    Image = Category;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Process Types (IN ORDERS)';
                    ObsoleteTag = '21.3';
                    RunObject = page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Process Types (IN ORDERS)")
                {
                    Caption = 'Process Types (IN ORDERS)';
                    ToolTip = 'Process Types (IN ORDERS)';
                    Image = Category;
                    RunObject = page "BET FN EDI Partner IN Ords Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Dokumentenarten (IN INVRPT)")
                {
                    Caption = 'Dokumentenarten (IN INVRPT)';
                    ToolTip = 'Document Types (IN INVRPT)';
                    Image = Category;
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Document Types (IN INVRPT)';
                    ObsoleteTag = '21.3';
                    RunObject = page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
                action("Document Types (IN INVRPT)")
                {
                    Caption = 'Document Types (IN INVRPT)';
                    ToolTip = 'Document Types (IN INVRPT)';
                    Image = Category;
                    RunObject = page "BET FN EDI Ptnr INVRPT Doc Typ";
                    RunPageLink = "EDI Partner Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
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
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Order Types (out)';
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
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Process Types (IN ORDERS)';
                    ObsoleteTag = '21.3';
                }
                actionref("Process Types (IN ORDERS)_Promoted"; "Process Types (IN ORDERS)")
                {
                }
                actionref("Dokumentenarten (IN INVRPT)_Promoted"; "Dokumentenarten (IN INVRPT)")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22608 Pending removal - action will be replaced by new action Document Types (IN INVRPT)';
                    ObsoleteTag = '21.3';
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