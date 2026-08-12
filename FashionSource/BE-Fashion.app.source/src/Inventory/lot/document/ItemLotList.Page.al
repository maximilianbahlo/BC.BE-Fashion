namespace BeTerna.Fashion.Inventory.Lot.Document;

page 5407865 "Item Lot List"
{
    AccessByPermission = tabledata "BET FN Lot Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Item Lots';
    CardPageId = "Item Lot Card";
    DataCaptionFields = "Item No.", "Lot Code";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Lot Header";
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
                field("Lot Code"; Rec."Lot Code")
                {
                }
                field("Lot Description"; Rec."Lot Description")
                {
                }
                field("Size Run Type"; Rec."Size Run Type")
                {
                }
                field("Size Run Type Code"; Rec."Size Run Type Code")
                {
                }
                field("Lot Type"; Rec."Item Lot Type")
                {
                }
                field("Lot Quantity"; Rec."Lot Quantity")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }
}
