page 5581067 "BET FN Package Pre. Lots"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Lots';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Lot";
    UsageCategory = Lists;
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
                field("Lot Code"; Rec."Lot Code")
                {
                    Editable = false;
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                    Editable = false;
                }
                field("No. of Lots"; Rec."No. of Lots")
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
