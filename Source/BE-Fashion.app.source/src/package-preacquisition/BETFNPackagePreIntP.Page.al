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
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the number of the assigned document.';
                    Visible = false;
                }
                field("Internal Package No."; Rec."Internal Package No.")
                {
                    ToolTip = 'Specifies the internal No. of the used package dimension.';
                }
                field(Lenght; Rec.Lenght)
                {
                    ToolTip = 'Specifies the length of the packages in cm.';
                }
                field(Width; Rec.Width)
                {
                    ToolTip = 'Specifies the width of the packages in cm.';
                }
                field(Height; Rec.Height)
                {
                    ToolTip = 'Specifies the height of the packages in cm.';
                }
                field("Net Weight"; Rec."Net Weight")
                {
                    ToolTip = 'Specifies the net weight of the packages in kg.';
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                    ToolTip = 'Specifies the gross weight of the packages in kg.';
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                    ToolTip = 'Specifies how many of these packages are assigned to this preacquisition.';
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                    ToolTip = 'Specifies the quantity of items used per package.';
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                    ToolTip = 'Specifies which total quantity these packages have.';
                }
            }
        }
    }
}
