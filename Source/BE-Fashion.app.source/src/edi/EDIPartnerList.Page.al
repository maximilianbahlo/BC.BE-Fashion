page 5407750 "EDI Partner List"
{
    // BEDAV BL 10.03.2016 : Aktionen für Umschlüsselungen
    // BEDAV BL 05.04.2016 : Aktion "Auftragsarten (IN ORDERS)"

    Caption = 'EDI Partner List';
    CardPageID = "EDI Partner Card";
    Editable = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Process Types (Export),Process Types (Import),Conversion';
    SourceTable = "EDI Partner";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("No. of Vendors Assigned"; "No. of Vendors Assigned")
                {
                }
                field("No. of Customer Assigned"; "No. of Customer Assigned")
                {
                }
                field("Process Type IN PRICAT"; "Process Type IN PRICAT")
                {
                }
                field("Process Type IN ORDRSP"; "Process Type IN ORDRSP")
                {
                }
                field("Process Type IN DESADV"; "Process Type IN DESADV")
                {
                }
                field("Process Type IN INVOIC"; "Process Type IN INVOIC")
                {
                }
                field("Message Sender Type"; "Message Sender Type")
                {
                }
                field("Message Sender"; "Message Sender")
                {
                }
            }
        }
        area(factboxes)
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

