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

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Line No."; Rec."Line No.")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item a label has to be printed.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ToolTip = 'Specifies the description of the item in the line.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                    ToolTip = 'Specifies the colour of the item on the line.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the description of the colour in the line.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                    ToolTip = 'Specifies the size run of the item on the line.';
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                    ToolTip = 'Specifies the size of the item on the line.';
                }
                field("Print Size"; Rec."Print Size")
                {
                    ToolTip = 'Specifies the print description of the size that will be printed on the label.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the EAN';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the code of the location where the items exists.';
                    Visible = false;
                }
                field("Zone Code"; Rec."Zone Code")
                {
                    ToolTip = 'Specifies the zone in which the item exists.';
                    Visible = false;
                }
                field("Bin Code"; Rec."Bin Code")
                {
                    ToolTip = 'Specifies the bin in which the item exists.';
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the number of labels that should be printed.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the price for one unit on the line that will be printed on the label.';
                }
                field("Label Price (LCY)"; Rec."Label Price (LCY)")
                {
                    ToolTip = 'Specifies the label price for one unit on the line that will be printed on the label.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the code for the currency of the sales price.';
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

