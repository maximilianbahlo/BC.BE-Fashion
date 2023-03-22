page 5581066 "BET FN Package Pre. Items"
{
    Caption = 'Ordered Items';
    PageType = List;
    SourceTable = "BET FN Package Preacqu. Line";
    Editable = false;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the item to pack.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number 2 of the item to pack.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Caption = 'Outstanding Quantity';
                    ToolTip = 'Specifies the outstanding quantity of the item.';
                }
            }
        }
    }
}
