page 5581074 "BET FN Package Pre. Units"
{
    ApplicationArea = All;
    Caption = 'Package Pre. Units';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Unit";
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the assigned document.';
                    Visible = false;
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the item to pack.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the item to pack.';
                    Editable = false;
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which quantity of items in this size should be used per package.';
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity of the item sizes to pack of all assigned purchase orders.';
                    Editable = false;
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity to pack based on the order quantity for this size.';
                    Editable = false;
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity already packaged for this size.';
                    Editable = false;
                }
            }
        }
    }
}
