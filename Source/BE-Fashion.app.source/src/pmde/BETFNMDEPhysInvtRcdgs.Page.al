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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Number.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the colour of the current Item';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the quantity of the current Item';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size run of the current Item';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the size of the current Item';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the unit of Measure of the current Item';
                }
                field("Serial No."; Rec."Serial No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Serial No. of the current Item';
                }
                field("Lot No."; Rec."Lot No.")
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

