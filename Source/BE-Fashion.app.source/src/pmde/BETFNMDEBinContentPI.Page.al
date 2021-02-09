/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407711 "BET FN MDE Bin Content PI"
{
    Caption = 'Bin Content';
    Editable = false;
    PageType = List;
    SourceTable = "Bin Content";
    UsageCategory = None;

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
                field(Colour; "BET FN Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current colour code.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field("Size Run"; "BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; "BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size.';
                }
                field("Item Description"; "BET FN Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item Description.';
                }
            }
        }
    }

    actions
    {
    }
}

