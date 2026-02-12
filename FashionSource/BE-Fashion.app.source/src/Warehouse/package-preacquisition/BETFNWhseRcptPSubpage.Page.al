page 5581081 "BET FN Whse. Rcpt. P. Subpage"
{
    Caption = 'Lines';
    PageType = ListPart;
    SourceTable = "BET FN Whse. Receipt P. Line";
    Editable = false;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
            }
        }
    }
}
