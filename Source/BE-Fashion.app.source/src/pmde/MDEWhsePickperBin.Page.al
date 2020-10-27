/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407691 "MDE Whse. Pick per Bin"
{
    Caption = 'Warehouse Pick per Bin';
    Editable = false;
    SourceTable = "Warehouse Activity Line";
    SourceTableView = SORTING("Activity Type", "No.", "Sorting Sequence No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size.';
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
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

    var
        XpansionAudio_G: Option " ",Hint,Success,Error,ErrorScan;
}

