page 5407528 "Related Sales Orders FactBox"
{
    Caption = 'Related Orders';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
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
                    Visible = false;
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
        area(processing)
        {
            action(OpenCard)
            {
                Caption = 'Show Document';
                Image = Document;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CallOrderPage();
                end;
            }
        }
    }

    [Scope('OnPrem')]
    procedure DeleteTempTable()
    begin
        Reset();
        DeleteAll();
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CallTempTableCreationFromCust(var SearchTable_PT: Record "Customer Search")
    var
        SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        SearchMgt_LC.GetCustOrders(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CallTempTableCreationFromItem(var SearchTable_PT: Record "Item Search")
    var
        SearchMgt_LC: Codeunit "Search Mgt.";
    begin
        SearchMgt_LC.GetOrders(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure CallOrderPage()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, "Order No.") then begin
            SalesHeader_LT.SetRecFilter();
            Page.Run(Page::"Sales Order", SalesHeader_LT);
        end;
    end;
}

