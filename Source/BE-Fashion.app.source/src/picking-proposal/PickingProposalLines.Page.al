page 5232714 "Picking Proposal Lines"
{
    Caption = 'Picking Proposal Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "Picking Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Control5079232)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Editable = false;
                }
                field("Item Category Description"; "Item Category Description")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    Editable = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    Editable = false;
                }
                field("Size Run Code"; "Size Run Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field("Source Type"; "Source Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    Visible = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                }
                field("Source Document"; "Source Document")
                {
                    Visible = false;
                }
                field("Source Quantity"; "Source Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = true;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Qty. not allocated"; "Qty. not allocated")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Amount (LCY) not allocated"; "Amount (LCY) not allocated")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Visible = false;
                }
                field(Finished; Finished)
                {
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Whs. Shipment No."; "Whs. Shipment No.")
                {
                    Editable = false;
                }
                field("Whs. Shipment Line No."; "Whs. Shipment Line No.")
                {
                    Editable = false;
                }
                field("Quantity man. updated"; "Quantity man. updated")
                {
                    Editable = false;
                }
                field("Quantity man. updated from"; "Quantity man. updated from")
                {
                    Editable = false;
                }
                field("Quantity man. updated Date"; "Quantity man. updated Date")
                {
                    Editable = false;
                }
                field("Quantity man. updated Time"; "Quantity man. updated Time")
                {
                    Editable = false;
                }
                field("Quantity man. updated OrigQty"; "Quantity man. updated OrigQty")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079234; "Picking Proposal Line FactBox")
            {
                SubPageLink = "Document No." = FIELD("Document No."),
                              "Line No." = FIELD("Line No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group(Line)
            {
                Caption = 'Line';
                action("Show Document")
                {
                    Caption = 'Show Document';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Picking Proposal";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

