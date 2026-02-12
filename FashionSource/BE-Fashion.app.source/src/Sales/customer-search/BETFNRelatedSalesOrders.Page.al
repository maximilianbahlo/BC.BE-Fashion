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
    Extensible = true;
    Permissions = tabledata "Sales Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Order No."; Rec."Order No.")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                }
                field("Qty. shipped"; Rec."Qty. shipped")
                {
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Sales Order")
            {
                Caption = 'Sales Order';
                action(OpenCard2)
                {
                    Caption = 'Show Document';
                    ToolTip = 'Show Document';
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
        PageManagement: Codeunit "Page Management";
    begin
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, Rec."Order No.") then begin
            SalesHeader_LT.SetRecFilter();
            PageManagement.PageRun(SalesHeader_LT);
        end;
    end;
}

