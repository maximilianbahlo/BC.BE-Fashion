page 5581075 "BET FN Package Pre. Variants"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Variants';
    PageType = List;
    SourceTable = "BET FN Package Pre. Variant";
    UsageCategory = Lists;
    Editable = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    Visible = false;
                }
                field("Size Run Sequence"; Rec."Size Run Sequence")
                {
                    Visible = false;
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    Visible = false;
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                }
            }
        }
    }
}
