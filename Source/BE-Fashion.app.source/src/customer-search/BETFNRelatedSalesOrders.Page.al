/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407523 "BET FN Related Sales Orders"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Related Orders';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Related Sales Order Buf";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Name.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Amount.';
                }
                field("Qty. shipped"; Rec."Qty. shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Delivery Date.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Verkaufsauftrag)
            {
                Caption = 'Sales Order';
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Sales Order';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action(OpenCard)
                {
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Tooltip = 'Show Document';
                    Image = Document;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#21336 Pending removal - field will be removed in future updates';
                    ObsoleteTag = '21.3';
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallOrderCard();
                    end;
                }
            }
            group("Sales Order")
            {
                Caption = 'Sales Order';
                action(OpenCard2)
                {
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Tooltip = 'Show Document';
                    Image = Document;

                    trigger OnAction()
                    begin
                        CallOrderCard();
                    end;
                }
            }
        }
    }

    procedure CallTempTableCreationFromItem(var SearchTable_PT: Record "BET FN Item Search")
    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
    begin
        BETFNItemSearchMgt.GetOrders(SearchTable_PT, Rec);
    end;

    procedure CallOrderCard()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, Rec."Order No.") then begin
            SalesHeader_LT.SetRecFilter();
            Page.Run(Page::"Sales Order", SalesHeader_LT);
        end;
    end;
}

