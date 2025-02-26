page 5581066 "BET FN Package Pre. Items"
{
    Caption = 'Ordered Items';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Line";
    Editable = false;
    ApplicationArea = All;
    UsageCategory = None;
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
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Outstanding Quantity';
                }
            }
        }
    }
}
