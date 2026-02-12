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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Qty. Recorded"; Rec."Qty. Recorded")
                {
                }
                field("Qty. Expected"; Rec."Qty. Expected")
                {
                }
                field("Qty. Difference"; Rec."Qty. Difference")
                {
                }
                field("Variant Text"; Rec."Variant Text")
                {
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN Code, switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

