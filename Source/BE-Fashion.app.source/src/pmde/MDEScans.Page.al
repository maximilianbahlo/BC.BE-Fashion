/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407706 "MDE Scans"
{
    Caption = 'ADCS Scans';
    Editable = false;
    PageType = List;
    SourceTable = "MDE Process";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item Number.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Colour of Item Number.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current quantity of Item Number.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Size Run of Item Number.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Size of Item Number.';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Unit of Measure of Item Number.';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Serial Number of Item Number.';
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Lot No. of Item Number.';
                }
            }
        }
    }

    actions
    {
    }
}

