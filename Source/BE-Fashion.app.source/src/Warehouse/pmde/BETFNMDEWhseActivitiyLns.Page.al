/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407727 "BET FN MDE Whse Activitiy Lns"
{
    Caption = 'MDE Whse.Activitiy Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Warehouse Activity Line";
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
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field(ColourSizeRunSize; Rec."BET FN Colour" + ' | ' + Rec."BET FN Size Run" + ' | ' + Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Colour, Size Run and Size.';
                    Caption = 'Colour, Size Run and Size';
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    ToolTip = 'Specifies the value of the Qty. Outstanding field.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity field.';
                }
                field("Qty. Handled"; Rec."Qty. Handled")
                {
                    ToolTip = 'Specifies the value of the Qty. Handled field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    Visible = false;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the value of the Bin Code field.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

