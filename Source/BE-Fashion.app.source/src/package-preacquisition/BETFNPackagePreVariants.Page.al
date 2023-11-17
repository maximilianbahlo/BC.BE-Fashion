page 5581075 "BET FN Package Pre. Variants"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Variants';
    PageType = List;
    SourceTable = "BET FN Package Pre. Variant";
    UsageCategory = Lists;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the number of the assigned document.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item to pack.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the item to pack.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the size run of the item to pack.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the item to pack.';
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ToolTip = 'Specifies the the Size Run Group where the size run belongs to.';
                    Visible = false;
                }
                field("Size Run Sequence"; Rec."Size Run Sequence")
                {
                    ToolTip = 'Specifies the Sequence of the Size Run.';
                    Visible = false;
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    ToolTip = 'Specifies the Sequence of the Size.';
                    Visible = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ToolTip = 'Specifies the total quantity to pack of all assigned purchase orders.';
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                    ToolTip = 'Specifies the total quantity to pack based on the order quantity.';
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                    ToolTip = 'Specifies the total quantity already packaged.';
                }
            }
        }
    }
}
