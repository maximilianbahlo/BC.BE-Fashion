/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232714 "BET FN Picking Proposal Lines"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Picking Proposal Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Picking Proposal Line";
    Extensible = true;
    Permissions = tabledata "BET FN Picking Proposal Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079232)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source No."; Rec."Source No.")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Editable = false;
                }
                field("Item Category Description"; Rec."Item Category Description")
                {
                    AssistEdit = false;
                    DrillDown = false;
                    Editable = false;
                    Lookup = false;
                }
                field("EAN-Code"; Rec."EAN-Code")
                {
                    Editable = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38558: replaced by GTIN. Switch to the new field immediately.';
                    ObsoleteTag = '26.3';
                }
                field("GTIN Code"; Rec."GTIN Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    Editable = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = false;
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field("Source Type"; Rec."Source Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Source Subtype"; Rec."Source Subtype")
                {
                    Visible = false;
                }
                field("Source Line No."; Rec."Source Line No.")
                {
                }
                field("Source Document"; Rec."Source Document")
                {
                    Visible = false;
                }
                field("Source Quantity"; Rec."Source Quantity")
                {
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
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = true;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Qty. not allocated"; Rec."Qty. not allocated")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Amount (LCY) not allocated"; Rec."Amount (LCY) not allocated")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Visible = false;
                }
                field(Finished; Rec.Finished)
                {
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Whs. Shipment No."; Rec."Whs. Shipment No.")
                {
                    Editable = false;
                }
                field("Whs. Shipment Line No."; Rec."Whs. Shipment Line No.")
                {
                    Editable = false;
                }
                field("Quantity man. updated"; Rec."Quantity man. updated")
                {
                    Editable = false;
                }
                field("Quantity man. updated from"; Rec."Quantity man. updated from")
                {
                    Editable = false;
                }
                field("Quantity man. updated Date"; Rec."Quantity man. updated Date")
                {
                    Editable = false;
                }
                field("Quantity man. updated Time"; Rec."Quantity man. updated Time")
                {
                    Editable = false;
                }
                field("Quantity man. updated OrigQty"; Rec."Quantity man. updated OrigQty")
                {
                    Editable = false;
                }
                field("Delivery Accuracy Item/Colour"; Rec."Delivery Accuracy Item/Colour")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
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

    trigger OnAfterGetRecord()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
    begin
        ThresholdFieldsVisible_G := false;
        if PickingProposalHeader_LT.Get(Rec."Document No.") then
            ThresholdFieldsVisible_G := PickingProposalHeader_LT."Threshold Value" <> 0;
    end;

    var
        ThresholdFieldsVisible_G: Boolean;
}

