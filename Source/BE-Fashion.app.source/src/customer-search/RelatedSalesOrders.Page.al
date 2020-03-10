page 5407523 "Related Sales Orders"
{
    Caption = 'Related Orders';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Related Sales Order Buffer";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Order No."; "Order No.")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Sell-to Name"; "Sell-to Name")
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                }
                field("Outstanding Amount"; "Outstanding Amount")
                {
                }
                field("Qty. shipped"; "Qty. shipped")
                {
                }
                field("First Delivery Date"; "First Delivery Date")
                {
                }
                field("Last Delivery Date"; "Last Delivery Date")
                {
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
                    Caption = 'Show Document';
                    Image = Document;
                    Promoted = true;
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
    procedure CallTempTableCreationFromItem(var SearchTable_PT: Record "Item Search")
    var
        SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        SearchMgt_LC.GetOrders(SearchTable_PT, Rec);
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

