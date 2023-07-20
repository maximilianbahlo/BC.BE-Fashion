/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407575 "BET FN Mobile Transfer Orders"
{
    ApplicationArea = All;
    Caption = 'Transfer Orders';
    CardPageID = "BET FN Mobile Transfer Order";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Transfer Header";
    SourceTableView = SORTING("No.");
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;

                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ToolTip = 'Specifies the code of the location that the items are transferred to.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies whether the transfer order is open or has been released for warehouse handling.';
                }
                field("BET FN Quantity"; Rec."BET FN Quantity")
                {
                    ToolTip = 'Specifies the total quantity of the item.';
                }
                field("BET FN Quantity Received"; Rec."BET FN Quantity Received")
                {
                    ToolTip = 'Specifies the quantity of the items that are already received.';
                }
                field("BET FN Quantity Shipped"; Rec."BET FN Quantity Shipped")
                {
                    ToolTip = 'Specifies the quantity of the items that are already shipped.';
                }
                field("BET FN Outstanding Quantity"; Rec."BET FN Outstanding Quantity")
                {
                    ToolTip = 'Specifies the quantity of the items that remains to be shipped.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                }
            }
        }
    }
}

