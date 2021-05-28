#if ONPREM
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
    CardPageID = "BET FN EDI Partner Card";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Process Types (Export),Process Types (Import),Conversion';
    SourceTable = "BET FN EDI Partner";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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
                }
                field("No. of Customer Assigned"; Rec."No. of Customer Assigned")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Customer Assigned.';
                }
                field("Process Type IN PRICAT"; Rec."Process Type IN PRICAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN PRICAT Process Type.';
                }
                field("Process Type IN ORDRSP"; Rec."Process Type IN ORDRSP")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN ORDRSP Process Type.';
                }
                field("Process Type IN DESADV"; Rec."Process Type IN DESADV")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN DESADV Process Type.';
                }
                field("Process Type IN INVOIC"; Rec."Process Type IN INVOIC")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the IN INVOIC Process Type.';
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
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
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
                    Tooltip = 'Process Types (IN ORDERS)';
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
                    Tooltip = 'Document Types (IN INVRPT)';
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
#endif