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
    Permissions = tabledata "BET FN Picking Proposal Header" = r;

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
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        AllocateableQty_G := 0;
        if PickingProposalHeader_LT.Get(Rec."Document No.") then
            AllocateableQty_G := PickingProposalMgt_LC.GetMaxQuantityToAllocate(Rec."Location Code", Rec."Item No.", Rec."Variant Code");
    end;

    var
        AllocateableQty_G: Decimal;
}

