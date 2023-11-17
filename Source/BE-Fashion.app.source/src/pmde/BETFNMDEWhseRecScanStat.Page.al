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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No..';
                }
                field("Qty. Recorded"; Rec."Qty. Recorded")
                {
                    ToolTip = 'Specifies the current recorded quantity for this item.';
                }
                field("Qty. Expected"; Rec."Qty. Expected")
                {
                    ToolTip = 'Specifies the expected quantity for this item.';
                }
                field("Qty. Difference"; Rec."Qty. Difference")
                {
                    ToolTip = 'Specifies the difference quantity for this item.';
                }
                field("Variant Text"; Rec."Variant Text")
                {
                    ToolTip = 'Specifies the current Variant (colour, size run, size) for this item.';
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the current EAN for this item.';
                }
            }
        }
    }

    actions
    {
    }
}

