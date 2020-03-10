page 5407598 "Item Properties Cockpit"
{
    // BE.Commerce

    Caption = 'Item Properties Cockpit';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Item Properties Check Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; "Webshop Channel Code")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Enabled = false;
                }
                field("No. of Colours"; "No. of Colours")
                {
                }
                field("No. of Variants"; "No. of Variants")
                {
                }
                field("No. of Webshop Variants"; "No. of Webshop Variants")
                {
                }
                field("No. of Released Item Variants"; "No. of Released Item Variants")
                {
                }
                field("No. of Meta Titles"; "No. of Meta Titles")
                {
                }
                field("No. of Short Descriptions"; "No. of Short Descriptions")
                {
                }
                field("No. of Long Descriptions"; "No. of Long Descriptions")
                {
                }
                field("No. of Webshop Categories"; "No. of Webshop Categories")
                {
                }
                field("No. of Free Text Attributes"; "No. of Free Text Attributes")
                {
                }
                field("No. of Dynamic Attributes"; "No. of Dynamic Attributes")
                {
                }
                field("No. of Item Cross Sellings"; "No. of Item Cross Sellings")
                {
                }
                field("No. of Item Prices"; "No. of Item Prices")
                {
                }
                field("No. of Attachments"; "No. of Attachments")
                {
                }
                field("No. of Errors"; "No. of Errors")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Webshop Item Card")
            {
                Caption = 'Webshop Item Card';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Webshop Item Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            action("Webshop Item Price")
            {
                Caption = 'Webshop Item Price';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("Item No.");
            }
        }
    }

    [Scope('OnPrem')]
    procedure SetTempRecord(var ItemPropertiesCheckBuffer_PTT: Record "Item Properties Check Buffer" temporary)
    begin
        if ItemPropertiesCheckBuffer_PTT.FindSet() then
            repeat
                Rec := ItemPropertiesCheckBuffer_PTT;
                Insert();
            until ItemPropertiesCheckBuffer_PTT.Next() = 0;
    end;
}

