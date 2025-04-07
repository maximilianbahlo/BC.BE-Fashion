page 5581069 "BET FN Package Pre. P. Orders"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Purchase Orders';
    PageType = List;
    SourceTable = "BET FN Package Pre. Purch. O.";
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
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                }
            }
        }
    }
}
