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
        area(content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the assigned document.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the variant of the item to pack.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the item to pack.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the item to pack.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the item to pack.';
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the the Size Run Group where the size run belongs to.';
                    Visible = false;
                }
                field("Size Run Sequence"; Rec."Size Run Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence of the Size Run.';
                    Visible = false;
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Sequence of the Size.';
                    Visible = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity to pack of all assigned purchase orders.';
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity to pack based on the order quantity.';
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the total quantity already packaged.';
                }
            }
        }
    }
}
