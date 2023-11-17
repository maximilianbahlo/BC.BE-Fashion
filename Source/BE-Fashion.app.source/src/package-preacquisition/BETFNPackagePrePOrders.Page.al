page 5581069 "BET FN Package Pre. P. Orders"
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Purchase Orders';
    PageType = List;
    SourceTable = "BET FN Package Pre. Purch. O.";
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
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies the number of the purchase order assigned to the document.';
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ToolTip = 'Specifies the outstanding quantity of the purchase order at the moment of assignment.';
                }
            }
        }
    }
}
