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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size.';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the outstanding quantity to pick.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
        }
    }
}

