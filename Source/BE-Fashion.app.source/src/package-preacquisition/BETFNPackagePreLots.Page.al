page 5581067 "BET FN Package Pre. Lots"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Lots';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Lot";
    UsageCategory = Lists;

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
                field("Lot Code"; Rec."Lot Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Lot code of the item to pack.';
                    Editable = false;
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of items per package.';
                    Editable = false;
                }
                field("No. of Lots"; Rec."No. of Lots")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which no. of lots should be used per package.';
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity of the item lot to pack of all assigned purchase orders.';
                    Editable = false;
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity to pack based on the order quantity for this item lot.';
                    Editable = false;
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity already packaged for this item lot.';
                    Editable = false;
                }
            }
        }
    }
}
