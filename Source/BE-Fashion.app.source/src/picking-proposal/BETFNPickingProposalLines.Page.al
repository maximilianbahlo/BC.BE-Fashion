/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232714 "BET FN Picking Proposal Lines"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Picking Proposal Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Line";

    layout
    {
        area(Content)
        {
            repeater(Control5079232)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ToolTip = 'Specifies the Source No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ToolTip = 'Specifies the Item Category Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    ToolTip = 'Specifies the Size Run Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ToolTip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ToolTip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ToolTip = 'Specifies the Source Line No.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ToolTip = 'Specifies the Source Document.';
                    Visible = false;
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
                    ToolTip = 'Specifies the Source Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outst. Qty. in Whse. Shipment"; Rec."Outst. Qty. in Whse. Shipment")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Warehouse Shipments.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = true;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ToolTip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                    Editable = false;
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    ToolTip = 'Specifies the quantity that is not allocated.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Amount (LCY) not allocated"; Rec."Amount (LCY) not allocated")
                {
                    ToolTip = 'Specifies the Amount (LCY) that is not allocated.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ToolTip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field(Finished; Rec.Finished)
                {
                    ToolTip = 'Specifies if the process is finished.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ToolTip = 'Specifies the Order Type (variable).';
                    Editable = false;
                    Visible = false;
                }
                field("Whs. Shipment No."; Rec."Whs. Shipment No.")
                {
                    ToolTip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Whs. Shipment Line No."; Rec."Whs. Shipment Line No.")
                {
                    ToolTip = 'Specifies the Warehouse Shipment Line No.';
                    Editable = false;
                }
                field("Quantity man. updated"; Rec."Quantity man. updated")
                {
                    ToolTip = 'Specifies if the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated from"; Rec."Quantity man. updated from")
                {
                    ToolTip = 'Specifies the user that has manually updated the quantity.';
                    Editable = false;
                }
                field("Quantity man. updated Date"; Rec."Quantity man. updated Date")
                {
                    ToolTip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated Time"; Rec."Quantity man. updated Time")
                {
                    ToolTip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated OrigQty"; Rec."Quantity man. updated OrigQty")
                {
                    ToolTip = 'Specifies "Quantity man. updated orig. Qty".';
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079234; "BET FN Pickg Prpsl Line FactB")
            {
                SubPageLink = "Document No." = field("Document No."),
                              "Line No." = field("Line No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Line)
            {
                Caption = 'Line';
                action("Show Document")
                {
                    Caption = 'Show Document';
                    ToolTip = 'Show Document';
                    Image = View;
                    RunObject = page "BET FN Picking Proposal";
                    RunPageLink = "No." = field("Document No.");
                    ShortcutKey = 'Shift+F7';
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

