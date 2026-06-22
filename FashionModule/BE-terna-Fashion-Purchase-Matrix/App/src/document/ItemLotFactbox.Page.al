namespace BeTerna.Fashion.Inventory.Lot.Document;

page 5618865 "Item Lot Factbox"
{
    Caption = 'Item Lots';
    PageType = ListPart;
    SourceTable = "BET FN Lot Header";
    ApplicationArea = All;
    Extensible = true;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Lot Code"; Rec."Lot Code")
                {
                }
                field("Item Lot Type"; Rec."Item Lot Type")
                {
                }
                field("Lot Description"; Rec."Lot Description")
                {
                }
            }
        }
    }
}
