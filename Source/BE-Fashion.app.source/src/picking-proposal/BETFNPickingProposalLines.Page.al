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
        area(content)
        {
            repeater(Control5079232)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Editable = false;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Description.';
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EAN Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Code.';
                    Editable = false;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Subtype.';
                    Visible = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Line No.';
                }
                field("Source Document"; Rec."Source Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document.';
                    Visible = false;
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Outst. Qty. in Whse. Shipment"; Rec."Outst. Qty. in Whse. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Warehouse Shipments.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = true;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                    Editable = false;
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is not allocated.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Amount (LCY) not allocated"; Rec."Amount (LCY) not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) that is not allocated.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Visible = false;
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                    Editable = false;
                    Visible = false;
                }
                field("Whs. Shipment No."; Rec."Whs. Shipment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment No.';
                    Editable = false;
                }
                field("Whs. Shipment Line No."; Rec."Whs. Shipment Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Shipment Line No.';
                    Editable = false;
                }
                field("Quantity man. updated"; Rec."Quantity man. updated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated from"; Rec."Quantity man. updated from")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has manually updated the quantity.';
                    Editable = false;
                }
                field("Quantity man. updated Date"; Rec."Quantity man. updated Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated Time"; Rec."Quantity man. updated Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies when the quantity was manually updated.';
                    Editable = false;
                }
                field("Quantity man. updated OrigQty"; Rec."Quantity man. updated OrigQty")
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
                    RunObject = Page "BET FN Picking Proposal";
                    RunPageLink = "No." = FIELD("Document No.");
                    ShortCutKey = 'Shift+F7';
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

