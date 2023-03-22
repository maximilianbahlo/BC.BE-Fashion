page 5581065 "BET FN Package Pre. Int. P."
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Internal Package';
    PageType = List;
    SourceTable = "BET FN Package Pre. Int. P.";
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
                field("Internal Package No."; Rec."Internal Package No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the internal No. of the used package dimension.';
                }
                field(Lenght; Rec.Lenght)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the length of the packages in cm.';
                }
                field(Width; Rec.Width)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the width of the packages in cm.';
                }
                field(Height; Rec.Height)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the height of the packages in cm.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the net weight of the packages in kg.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the gross weight of the packages in kg.';
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies how many of these packages are assigned to this preacquisition.';
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of items used per package.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies which total quantity these packages have.';
                }
            }
        }
    }
}
