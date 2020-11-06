/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407713 "MDE Phys. Invt. Recordings"
{
    Caption = 'ADCS Scans';
    Editable = false;
    PageType = List;
    SourceTable = "Phys. Invt. Record Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Number.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the current Item';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the current Item';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the current Item';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the current Item';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of Measure of the current Item';
                }
                field("Serial No."; "Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Serial No. of the current Item';
                }
                field("Lot No."; "Lot No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Lot No. of the current Item';
                }
            }
        }
    }

    actions
    {
    }
}

