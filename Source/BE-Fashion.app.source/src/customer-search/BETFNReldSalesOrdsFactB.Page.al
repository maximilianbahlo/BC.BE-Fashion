/// <summary>
/// [customer-search]
/// Modules: 
/// </summary>
page 5407528 "BET FN Reld Sales Ords FactB"
{
    Caption = 'Related Orders';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Related Sales Order Buf";
    SourceTableTemporary = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                    Visible = false;
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    ToolTip = 'Specifies the Sell-to Name.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Outstanding Amount"; Rec."Outstanding Amount")
                {
                    ToolTip = 'Specifies the Outstanding Amount.';
                }
                field("Qty. shipped"; Rec."Qty. shipped")
                {
                    ToolTip = 'Specifies the Shipped Quantity.';
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                    ToolTip = 'Specifies the First Delivery Date.';
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    ToolTip = 'Specifies the Last Delivery Date.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(OpenCard)
            {
                Caption = 'Show Document';
                ToolTip = 'Show Document';
                Image = Document;

                trigger OnAction()
                begin
                    CallOrderPage();
                end;
            }
        }
    }

    procedure DeleteTempTable()
    begin
        Rec.Reset();
        Rec.DeleteAll();
        CurrPage.Update(false);
    end;

    procedure CallTempTableCreationFromCust(var SearchTable_PT: Record "BET FN Customer Search")
    var
        BETFNCustomerSearchMgt: Codeunit "BET FN Customer Search Mgt.";
    begin
        BETFNCustomerSearchMgt.GetCustOrders(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;

    procedure CallTempTableCreationFromItem(var SearchTable_PT: Record "BET FN Item Search")
    var
        BETFNItemSearchMgt: Codeunit "BET FN Item Search Mgt.";
    begin
        BETFNItemSearchMgt.GetOrders(SearchTable_PT, Rec);
        CurrPage.Update(false);
    end;

    procedure CallOrderPage()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, Rec."Order No.") then begin
            SalesHeader_LT.SetRecFilter();
            Page.Run(Page::"Sales Order", SalesHeader_LT);
        end;
    end;
}

