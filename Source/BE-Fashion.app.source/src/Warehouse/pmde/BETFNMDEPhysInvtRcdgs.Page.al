/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407713 "BET FN MDE Phys Invt Rcdgs"
{
    Caption = 'ADCS Scans';
    Editable = false;
    PageType = List;
    SourceTable = "Phys. Invt. Record Line";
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
                    ToolTip = 'Specifies the Item Number.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the colour of the current Item';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity of the current Item';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the size run of the current Item';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the size of the current Item';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the unit of Measure of the current Item';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ToolTip = 'Specifies the Serial No. of the current Item';
                }
                field("Lot No."; Rec."Lot No.")
                {
                    ToolTip = 'Specifies the Lot No. of the current Item';
                }
            }
        }
    }

    actions
    {
    }
}

