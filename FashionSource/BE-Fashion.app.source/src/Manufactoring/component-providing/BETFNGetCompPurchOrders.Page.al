page 5407519 "BET FN Get Comp Purch Orders"
{
    ApplicationArea = All;
    Caption = 'Get Purchase Orders for Component Providing';
    Editable = false;
    Extensible = false;
    PageType = List;
    SourceTable = "Purchase Header";
    SourceTableTemporary = true;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Orders)
            {
                field("No."; Rec."No.")
                {
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                }
            }
        }
    }

    internal procedure SetPurchaseOrders(var TempPurchaseOrder: Record "Purchase Header" temporary)
    begin
        Rec.Copy(TempPurchaseOrder, true);
    end;

    internal procedure GetSelectedPurchaseOrders(var TempPurchaseOrder: Record "Purchase Header" temporary)
    begin
        TempPurchaseOrder.Copy(Rec, true);
        CurrPage.SetSelectionFilter(TempPurchaseOrder);
    end;
}