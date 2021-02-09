/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407686 "BET FN MDE Whse Rec Scan Stat"
{
    Caption = 'MDE Whse. Rec. Scan Stat.';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Scan Check Line";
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
                    ToolTip = 'Specifies the Item No..';
                }
                field("Qty. Recorded"; "Qty. Recorded")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current recorded quantity for this item.';
                }
                field("Qty. Expected"; "Qty. Expected")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the expected quantity for this item.';
                }
                field("Qty. Difference"; "Qty. Difference")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the difference quantity for this item.';
                }
                field("Variant Text"; "Variant Text")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current Variant (colour, size run, size) for this item.';
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the current EAN for this item.';
                }
            }
        }
    }

    actions
    {
    }
}

