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
                    ToolTip = 'Specifies the current Item Number.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the current colour code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the current size.';
                }
                field("Item Description"; Rec."BET FN Item Description")
                {
                    ToolTip = 'Specifies the current Item Description.';
                }
            }
        }
    }

    actions
    {
    }
}

