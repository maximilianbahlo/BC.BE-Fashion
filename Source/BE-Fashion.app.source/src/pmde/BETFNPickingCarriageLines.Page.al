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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No. for this Document.';
                    Visible = false;
                }
                field("Container No."; Rec."Container No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Container No. for this Line. This must be unique!';
                }
                field(Barcode; Rec.Barcode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
                }
                field("Package Header exists"; Rec."Package Header exists")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
                }
                field("RGB Value"; Rec."RGB Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the RGB Value.';
                }
                field("RGB Value (Red)"; Rec."RGB Value (Red)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the red RGB Value.';
                }
                field("RGB Value (Green)"; Rec."RGB Value (Green)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the green RGB Value.';
                }
                field("RGB Value (Blue)"; Rec."RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the blue RGB Value.';
                }
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the picture for container no, to show the correct container in process.';
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action("Show Document")
                {
                    ApplicationArea = Basic, Suite;
                    Caption = 'Show Document';
                    Image = View;
                    ShortCutKey = 'Shift+F7';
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

