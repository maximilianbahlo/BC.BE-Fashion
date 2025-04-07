/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407700 "BET FN Picking Carriage Sub"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Picking Carriage Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                }
                field(Barcode; Rec.Barcode)
                {
                    ApplicationArea = All;
                }
                field("Package Header exists"; Rec."Package Header exists")
                {
                    ApplicationArea = All;
                }
#pragma warning disable AW0009
                field(Picture; Rec.Picture)
                {
#pragma warning restore AW0009
                    ApplicationArea = All;
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ApplicationArea = All;
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ApplicationArea = All;
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action(Picks)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Picks';
                    Image = PickLines;
                    RunObject = page "Warehouse Activity Lines";
                    RunPageLink = "BET FN Picking Carriage No" = field("Document No."),
                                  "BET FN Picking Container No" = field(Barcode);
                    ToolTip = 'View the related picks.';
                }
            }
        }
    }
}

