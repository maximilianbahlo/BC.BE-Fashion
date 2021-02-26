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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Tooltip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field(ColourSizeRunSize; Rec."BET FN Colour" + ' | ' + Rec."BET FN Size Run" + ' | ' + Rec."BET FN Size")
                {
                    Tooltip = 'Specifies the Colour, Size Run and Size.';
                    Caption = 'Colour, Size Run and Size';
                    ApplicationArea = All;
                }
                field("Qty. Outstanding"; Rec."Qty. Outstanding")
                {
                    Tooltip = 'Specifies the value of the Qty. Outstanding field.';
                    ApplicationArea = All;
                }
                field(Quantity; Rec.Quantity)
                {
                    Tooltip = 'Specifies the value of the Quantity field.';
                    ApplicationArea = All;
                }
                field("Qty. Handled"; Rec."Qty. Handled")
                {
                    Tooltip = 'Specifies the value of the Qty. Handled field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Tooltip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Bin Code"; Rec."Bin Code")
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

