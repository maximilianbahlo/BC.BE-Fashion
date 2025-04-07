page 5581074 "BET FN Package Pre. Units"
{
    ApplicationArea = All;
    Caption = 'Package Pre. Units';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Unit";
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;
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
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    Editable = false;
                }
                field("Quantity to Pack"; Rec."Quantity to Pack")
                {
                    Editable = false;
                }
                field("Quantity Packed"; Rec."Quantity Packed")
                {
                    Editable = false;
                }
            }
        }
    }
}
