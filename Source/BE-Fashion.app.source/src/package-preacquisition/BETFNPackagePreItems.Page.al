page 5581066 "BET FN Package Pre. Items"
{
    Caption = 'Ordered Items';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Line";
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
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the number 2 of the item to pack.';
                }
                field(Quantity; Rec.Quantity)
                {
                    Caption = 'Outstanding Quantity';
                    ToolTip = 'Specifies the outstanding quantity of the item.';
                }
            }
        }
    }
}
