/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407709 "Picking Carriage Lines"
{
    Caption = 'Picking Carriage Lines';
    DeleteAllowed = false;
    Editable = false;
    PageType = List;
    SourceTable = "Picking Carriage Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No. for this Document.';
                    Visible = false;
                }
                field("Container No."; "Container No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Container No. for this Line. This must be unique!';
                }
                field(Barcode; Barcode)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
                }
                field("Package Header exists"; "Package Header exists")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Barcode for the container no.! This Field is intial insert by the Container No.';
                }
                field("RGB Value"; "RGB Value")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the RGB Value.';
                }
                field("RGB Value (Red)"; "RGB Value (Red)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the red RGB Value.';
                }
                field("RGB Value (Green)"; "RGB Value (Green)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the green RGB Value.';
                }
                field("RGB Value (Blue)"; "RGB Value (Blue)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the blue RGB Value.';
                }
                field(Picture; Picture)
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Shift+F7';
                    ToolTip = 'Open the document that the selected line exists on.';

                    trigger OnAction()
                    var
                        PickingCarriageHeader_LT: Record "Picking Carriage Header";
                        PickingCarriage_LP: Page "Picking Carriage";
                    begin
                        PickingCarriageHeader_LT.Get("Document No.");
                        Clear(PickingCarriage_LP);
                        PickingCarriage_LP.SetRecord(PickingCarriageHeader_LT);
                        PickingCarriage_LP.RunModal;
                    end;
                }
            }
        }
    }
}

