/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407598 "BET FN Item Properties Cockpit"
{
    // [be-commerce]

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Properties Cockpit';
    DelayedInsert = false;
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    LinksAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Item Properties Chk Buf";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Webshop Channel Code"; Rec."Webshop Channel Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Webshop Channel Code.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Enabled = false;
                }
                field("No. of Colours"; Rec."No. of Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours.';
                }
                field("No. of Variants"; Rec."No. of Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Variants.';
                }
                field("No. of Webshop Variants"; Rec."No. of Webshop Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Webshop Variants.';
                }
                field("No. of Released Item Variants"; Rec."No. of Released Item Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Released Item Variants.';
                }
                field("No. of Meta Titles"; Rec."No. of Meta Titles")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Meta Titles.';
                }
                field("No. of Short Descriptions"; Rec."No. of Short Descriptions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Short Descriptions.';
                }
                field("No. of Long Descriptions"; Rec."No. of Long Descriptions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Long Descriptions.';
                }
                field("No. of Webshop Categories"; Rec."No. of Webshop Categories")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Webshop Categories.';
                }
                field("No. of Free Text Attributes"; Rec."No. of Free Text Attributes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Free Text Attributes.';
                }
                field("No. of Dynamic Attributes"; Rec."No. of Dynamic Attributes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Dynamic Attributes.';
                }
                field("No. of Item Cross Sellings"; Rec."No. of Item Cross Sellings")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Item Cross Sellings.';
                }
                field("No. of Item Prices"; Rec."No. of Item Prices")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Item Prices.';
                }
                field("No. of Attachments"; Rec."No. of Attachments")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Attachments.';
                }
                field("No. of Errors"; Rec."No. of Errors")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Errors.';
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
                ApplicationArea = All;
                Caption = 'Webshop Item Card';
                Tooltip = 'Webshop Item Card';
                Image = ViewPage;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "BET FN WS Item Card";
                RunPageLink = "No." = FIELD("Item No.");
            }
            action("Webshop Item Price")
            {
                ApplicationArea = All;
                Caption = 'Webshop Item Price';
                Image = ViewPage;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                RunObject = Page "Sales Prices";
                RunPageLink = "Item No." = FIELD("Item No.");
                Visible = not ExtendedPriceEnabled;
                ToolTip = 'Set up sales prices for the selected item. An item price is automatically used on invoice lines when the specified criteria are met, such as customer, quantity, or ending date.';
                ObsoleteState = Pending;
                ObsoleteReason = 'Replaced by the new implementation (V16) of price calculation.';
                ObsoleteTag = '17.0';
            }
        }
    }

    var
        ExtendedPriceEnabled: Boolean;
        PriceCalculationMgt: Codeunit "Price Calculation Mgt.";

    trigger OnOpenPage()
    begin
        ExtendedPriceEnabled := PriceCalculationMgt.IsExtendedPriceCalculationEnabled();
    end;

    [Scope('OnPrem')]
    procedure SetTempRecord(var ItemPropertiesCheckBuffer_PTT: Record "BET FN Item Properties Chk Buf" temporary)
    begin
        if ItemPropertiesCheckBuffer_PTT.FindSet() then
            repeat
                Rec := ItemPropertiesCheckBuffer_PTT;
                Rec.Insert();
            until ItemPropertiesCheckBuffer_PTT.Next() = 0;
    end;
}

