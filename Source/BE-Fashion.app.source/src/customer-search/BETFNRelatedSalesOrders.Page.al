/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407523 "BET FN Related Sales Orders"
{
    ApplicationArea = All;
    UsageCategory = Administration;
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
                field("Order No."; "Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Name"; "Sell-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Name.';
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Amount.';
                }
                field("Qty. shipped"; "Qty. shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; "Last Delivery Date")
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
                Caption = 'Verkaufsauftrag';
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

                    trigger OnAction()
                    begin
                        CallOrderCard();
                    end;
                }
            }
        }
    }

    [Scope('OnPrem')]
    procedure CallTempTableCreationFromItem(var SearchTable_PT: Record "BET FN Item Search")
    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
    begin
        BETFNItemSearchMgt.GetOrders(SearchTable_PT, Rec);
    end;

    [Scope('OnPrem')]
    procedure CallOrderCard()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, "Order No.") then begin
            SalesHeader_LT.SetRecFilter();
            Page.Run(Page::"Sales Order", SalesHeader_LT);
        end;
    end;
}

