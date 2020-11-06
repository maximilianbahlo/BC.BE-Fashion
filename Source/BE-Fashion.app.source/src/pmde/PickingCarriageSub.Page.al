/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
page 5407700 "Picking Carriage Sub"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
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
                field(Picture; Picture)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the picture for container no, to show the correct container in process.';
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
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                Image = Line;
                action(Picks)
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Picks';
                    Image = PickLines;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Warehouse Activity Lines";
                    RunPageLink = "Picking Carriage No." = FIELD("Document No."),
                                  "Picking Container No." = FIELD(Barcode);
                    ToolTip = 'View the related picks.';
                }
            }
        }
    }
}

