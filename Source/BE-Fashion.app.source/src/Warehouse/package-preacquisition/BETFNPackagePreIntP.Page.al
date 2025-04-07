page 5581065 "BET FN Package Pre. Int. P."
{
    ApplicationArea = All;
    Caption = 'Package Preacquisition Internal Package';
    PageType = List;
    SourceTable = "BET FN Package Pre. Int. P.";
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
                field("Internal Package No."; Rec."Internal Package No.")
                {
                }
                field(Lenght; Rec.Lenght)
                {
                }
                field(Width; Rec.Width)
                {
                }
                field(Height; Rec.Height)
                {
                }
                field("Net Weight"; Rec."Net Weight")
                {
                }
                field("Gross Weight"; Rec."Gross Weight")
                {
                }
                field("No. of Packages"; Rec."No. of Packages")
                {
                }
                field("Qty. per Package Unit"; Rec."Qty. per Package Unit")
                {
                }
                field("Total Quantity"; Rec."Total Quantity")
                {
                }
            }
        }
    }
}
