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
                field(Picture; Rec.Picture)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the picture for container no, to show the correct container in process.';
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
                    RunPageLink = "BET FN Picking Carriage No" = FIELD("Document No."),
                                  "BET FN Picking Container No" = FIELD(Barcode);
                    ToolTip = 'View the related picks.';
                }
            }
        }
    }
}

