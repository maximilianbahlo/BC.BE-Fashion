/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232725 "BET FN Pickg Prpsl Line FactB"
{
    Caption = 'Picking Proposal Line FactBox';
    Editable = false;
    PageType = CardPart;
    SourceTable = "BET FN Picking Proposal Line";
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Proposal Header" = r,
        tabledata "BET FN Picking Proposal Presel" = r;

    layout
    {
        area(Content)
        {
            field("Item No."; Rec."Item No.")
            {
            }
            field("Item No. 2"; Rec."Item No. 2")
            {
            }
            field("Colour Code"; Rec."Colour Code")
            {
            }
            field("Size Run Code"; Rec."Size Run Code")
            {
            }
            field(Size; Rec.Size)
            {
            }
            field(Quantity; Rec.Quantity)
            {
            }
            field("Source Quantity"; Rec."Source Quantity")
            {
            }
            field("Outst. Qty. in Whse. Shipment"; Rec."Outst. Qty. in Whse. Shipment")
            {
            }
            field("Qty. not allocated"; Rec."Qty. not allocated")
            {
            }
            field("Allocateable Qty."; AllocateableQty_G)
            {
                ToolTip = 'Specifies the remaining quantity of this item and variant for the current location that is still available for allocation. Calculated as the location inventory (respecting any Allocation Zone Group) minus outstanding warehouse shipment quantities and quantities already allocated on open picking proposal lines.';
                BlankZero = true;
                Caption = 'Allocatable Quantity';
                DecimalPlaces = 0 : 2;
            }
            group(OrderCoverage)
            {
                Caption = 'Order Coverage';

                field("No. of Orders Fully Allocated"; PickingProposalHeader_G."No. of Orders Fully Allocated")
                {
                }
                field("No. of Orders Partly Allocated"; PickingProposalHeader_G."No. of Orders Partly Allocated")
                {
                }
                field("No. of Orders Not Allocated"; PickingProposalHeader_G."No. of Orders Not Allocated")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        AllocateableQty_G := 0;
        Clear(PickingProposalHeader_G);
        if PickingProposalHeader_G.Get(Rec."Document No.") then begin
            PickingProposalHeader_G.CalcFields("No. of Orders Fully Allocated", "No. of Orders Partly Allocated", "No. of Orders Not Allocated");
            AllocateableQty_G := PickingProposalMgt_LC.GetMaxQuantityToAllocate(Rec."Location Code", Rec."Item No.", Rec."Variant Code");
        end;
    end;

    var
        PickingProposalHeader_G: Record "BET FN Picking Proposal Header";
        AllocateableQty_G: Decimal;
}

