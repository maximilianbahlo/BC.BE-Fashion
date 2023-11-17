page 5581081 "BET FN Whse. Rcpt. P. Subpage"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Whse. Receipt P. Line";
    Editable = false;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item that was packaged.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item that was packaged.';
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the colour of the item that was packaged.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the size run of the item that was packaged.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the size of the item that was packaged.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the number 2 of the item that was packaged.';
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ToolTip = 'Specifies which order this item belongs to.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity of the item in the package.';
                }
            }
        }
    }
}
