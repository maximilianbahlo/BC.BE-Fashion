/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407686 "MDE Whse. Rec. Scan Stat."
{
    Caption = 'MDE Whse. Rec. Scan Stat.';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Scan Check Line";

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

