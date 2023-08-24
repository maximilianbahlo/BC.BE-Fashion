page 5407581 "BET FN Plan. Dim. Assign."
{
    ApplicationArea = All;
    Caption = 'Planning Dimension Assignment';
    PageType = List;
    SourceTable = "BET FN Plan. Dim. Assign.";
    UsageCategory = Lists;
    
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Purchaser Code"; Rec."Purchaser Code")
                {
                    ToolTip = 'Specifies the value of the Purchaser Code field.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the value of the Vendor No. field.';
                }
                field(Brand; Rec.Brand)
                {
                    ToolTip = 'Specifies the value of the Brand field.';
                }
                field("Main Waregroup"; Rec."Main Waregroup")
                {
                    ToolTip = 'Specifies the value of the Main Waregroup field.';
                }
            }
        }
    }
}
