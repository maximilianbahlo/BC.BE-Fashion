/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232714 "BET FN Picking Proposal Lines"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Picking Proposal Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Control5079232)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; "Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field("Item Category Description"; "Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("EAN-Code"; "EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN-Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Size Run Code"; "Size Run Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Source Type"; "Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; "Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source Line No."; "Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Source Document"; "Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                    Visible = false;
                }
                field("Source Quantity"; "Source Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Warehouse Shipments.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = true;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                    Editable = false;
                }
                field("Qty. not allocated"; "Qty. not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is not allocated.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Amount (LCY) not allocated"; "Amount (LCY) not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) that is not allocated.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field(Finished; Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                    Visible = false;
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Editable = false;
                    Visible = false;
                }
                field("Whs. Shipment No."; "Whs. Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Whs. Shipment Line No."; "Whs. Shipment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment Line No.';
                    Editable = false;
                }
                field("Quantity man. updated"; "Quantity man. updated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated from"; "Quantity man. updated from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has manually updated the quantity.';
                    Editable = false;
                }
                field("Quantity man. updated Date"; "Quantity man. updated Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated Time"; "Quantity man. updated Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated OrigQty"; "Quantity man. updated OrigQty")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies "Quantity man. updated orig. Qty".';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079234; "BET FN Pickg Prpsl Line FactB")
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Show Document';
                    Tooltip = 'Show Document';
                    Image = View;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Picking Proposal";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
                }
            }
        }
    }
}

