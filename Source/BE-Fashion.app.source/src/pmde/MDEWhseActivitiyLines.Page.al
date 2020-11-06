/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407727 "MDE Whse.Activitiy Lines"
{
    Caption = 'MDE Whse.Activitiy Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Warehouse Activity Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Tooltip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field("Colour+' | '+""Size Run""+' | '+Size"; Colour + ' | ' + "Size Run" + ' | ' + Size)
                {
                    Tooltip = 'Specifies the Colour, Size Run and Size.';
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; "Qty. Outstanding")
                {
                    Tooltip = 'Specifies the value of the Qty. Outstanding field.';
                    ApplicationArea = All;
                }
                field(Quantity; Quantity)
                {
                    Tooltip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Qty. Handled"; "Qty. Handled")
                {
                    Tooltip = 'Specifies the value of the Qty. Handled field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; "Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Bin Code"; "Bin Code")
                {
                    Tooltip = 'Specifies the value of the Bin Code field.';
                    ApplicationArea = All;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

