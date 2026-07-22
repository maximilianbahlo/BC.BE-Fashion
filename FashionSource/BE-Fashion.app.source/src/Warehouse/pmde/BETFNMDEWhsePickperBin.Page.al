/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407691 "BET FN MDE Whse Pick per Bin"
{
    Caption = 'Warehouse Pick per Bin';
    Editable = false;
    SourceTable = "Warehouse Activity Line";
    SourceTableView = sorting("Activity Type", "No.", "Sorting Sequence No.");
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    ObsoleteState = Pending;
    ObsoleteReason = 'Bug 49537 - Replaced by "BET FN MDE Whse. Picks per Bin".';
    ObsoleteTag = '28.3';

    layout
    {
        area(Content)
        {
#pragma warning disable AW0008
            repeater(Group)
#pragma warning restore AW0008
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the colour.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the size.';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ToolTip = 'Specifies the outstanding quantity to pick.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }
}

