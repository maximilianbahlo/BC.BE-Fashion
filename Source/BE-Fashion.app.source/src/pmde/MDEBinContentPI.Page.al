/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407711 "MDE Bin Content P. I."
{
    Caption = 'Bin Content';
    Editable = false;
    PageType = List;
    SourceTable = "Bin Content";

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
                    ToolTip = 'Specifies the current colour code.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Inventory where the item located.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current size.';
                }
                field("Item Description"; "Item Description")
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

