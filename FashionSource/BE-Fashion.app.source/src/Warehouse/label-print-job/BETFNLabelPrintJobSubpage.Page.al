/// <summary>
/// [label-print-job]
/// Modules: 
/// </summary>
page 5079322 "BET FN Label Print Job Subpage"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "BET FN Label Print Job Line";
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Print Size"; Rec."Print Size")
                {
                }
                field(EAN; Rec.EAN)
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field(GTIN; Rec.GTIN)
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    Visible = false;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Unit Price"; Rec."Unit Price")
                {
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    Visible = false;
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
                action("Item &Tracking Lines")
                {
                    Caption = 'Item Tracking Lines';
                    Image = ItemTrackingLines;
                    RunObject = page "BET FN Label Prt Job Trkg Lns";
                    RunPageLink = "Document No." = field("Document No."),
                                  "Document Line No." = field("Line No.");
                    ToolTip = 'Item Tracking Lines';
                }
            }
        }
    }
}

