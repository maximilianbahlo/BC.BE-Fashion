/// <summary>
/// [pmde]
/// Modules:
/// </summary>
page 5407709 "BET FN Picking Carriage Lines"
{
    Caption = 'Picking Carriage Lines';
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Picking Carriage Line";
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Carriage Header" = r;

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
#pragma warning disable AW0009
                field(Picture; Rec.Picture)
                {
#pragma warning restore AW0009
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action("Show Document")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show Document';
                    Image = View;
                    ShortcutKey = 'Shift+F7';
                    ToolTip = 'Open the document that the selected line exists on.';

                    trigger OnAction()
                    var
                        PickingCarriageHeader_LT: Record "BET FN Picking Carriage Header";
                        PickingCarriage_LP: Page "BET FN Picking Carriage";
                    begin
                        PickingCarriageHeader_LT.Get(Rec."Document No.");
                        Clear(PickingCarriage_LP);
                        PickingCarriage_LP.SetRecord(PickingCarriageHeader_LT);
                        PickingCarriage_LP.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Document_Promoted"; "Show Document")
                {
                }
            }
        }
    }
}

