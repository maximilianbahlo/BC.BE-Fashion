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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Item Number.';
                }
                field(Colour; Rec."BET FN Colour")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current colour code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field("Size Run"; Rec."BET FN Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; Rec."BET FN Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size.';
                }
                field("Item Description"; Rec."BET FN Item Description")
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

