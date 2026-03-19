namespace BeTerna.Fashion.Inventory.Availability.Document;

using BeTerna.Fashion.Inventory.Availability.Matrix;

page 5407811 "Avail Docs Assigned"
{
    ApplicationArea = All;
    Caption = 'Availability Documents Assigned';
    PageType = List;
    Editable = false;
    SourceTable = "Availability Document Assigned";
    SourceTableTemporary = true;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Company Name"; Rec."Company Name")
                {
                }
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                }
                field("Sell-to/Buy-from"; Rec."Sell-to/Buy-from")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Date"; Rec."Date")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Unit of Measure"; Rec."Unit of Measure")
                {
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                }
                field("Base Unit of Measure"; Rec."Unit of Measure (Base)")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Outstanding Quantity (Base)"; Rec."Outstanding Quantity (Base)")
                {
                }
                field("Quantity in Whse. Shpt."; Rec."Quantity in Whse. Shpt.")
                {
                }
                field("Quantity in Whse. Shpt. (Base)"; Rec."Quantity in Whse. Shpt. (Base)")
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Open Document")
                {
                    Caption = 'Open Document';
                    ToolTip = 'Shows the Document that the selected line is assigned to.';
                    Image = ViewDocumentLine;
                    trigger OnAction()
                    begin
                        ItemAvailMtxFunction.OpenAvailabilityEntryAssDocument(Rec);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
            }
        }
    }
    var
        ItemAvailMtxFunction: Codeunit "Item Avail Mtx Function";
}
