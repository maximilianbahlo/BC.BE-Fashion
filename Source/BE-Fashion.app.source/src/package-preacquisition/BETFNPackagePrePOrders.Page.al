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
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the purchase order assigned to the document.';
                }
                field("Purchase Order Quantity"; Rec."Purchase Order Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding quantity of the purchase order at the moment of assignment.';
                }
            }
        }
    }
}
