/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5594163 "BET FN MDE Whse. Picks per Bin"
{
    Caption = 'Warehouse Picks per Bin';
    Editable = false;
    SourceTable = "Warehouse Activity Line";
    SourceTableView = sorting("Activity Type", "No.", "Sorting Sequence No.");
    PageType = List;
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field(Colour; Rec."BET FN Colour")
                {
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                }
                field(Size; Rec."BET FN Size")
                {
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                }
            }
        }
    }
}