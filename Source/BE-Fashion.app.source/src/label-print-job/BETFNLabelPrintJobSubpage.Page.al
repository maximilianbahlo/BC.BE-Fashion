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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of the item a label has to be printed.';
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the item in the line.';
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the variant of the item on the line.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the colour of the item on the line.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the description of the colour in the line.';
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the size run of the item on the line.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Editable = false;
                    ToolTip = 'Specifies the size of the item on the line.';
                }
                field("Print Size"; "Print Size")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the print description of the size that will be printed on the label.';
                }
                field(EAN; EAN)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the EAN';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code of the location where the items exists.';
                    Visible = false;
                }
                field("Zone Code"; "Zone Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the zone in which the item exists.';
                    Visible = false;
                }
                field("Bin Code"; "Bin Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bin in which the item exists.';
                    Visible = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the number of labels that should be printed.';
                }
                field("Unit Price"; "Unit Price")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the price for one unit on the line that will be printed on the label.';
                }
                field("Label Price (LCY)"; "Label Price (LCY)")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the label price for one unit on the line that will be printed on the label.';
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the code for the currency of the sales price.';
                    Visible = false;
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
                action("Item &Tracking Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Item &Tracking Lines';
                    Image = ItemTrackingLines;
                    RunObject = Page "BET FN Label Prt Job Trkg Lns";
                    RunPageLink = "Document No." = FIELD("Document No."),
                                  "Document Line No." = FIELD("Line No.");
                    ToolTip = 'Item &Tracking Lines';
                }
            }
        }
    }
}

