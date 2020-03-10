page 5232725 "Picking Proposal Line FactBox"
{
    Caption = 'Picking Proposal Line FactBox';
    Editable = false;
    PageType = CardPart;
    SourceTable = "Picking Proposal Line";

    layout
    {
        area(content)
        {
            field("Item No."; "Item No.")
            {
            }
            field("Item No. 2"; "Item No. 2")
            {
            }
            field("Colour Code"; "Colour Code")
            {
            }
            field("Size Run Code"; "Size Run Code")
            {
            }
            field(Size; Size)
            {
            }
            field(Quantity; Quantity)
            {
            }
            field("Source Quantity"; "Source Quantity")
            {
            }
            field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
            {
            }
            field("Qty. not allocated"; "Qty. not allocated")
            {
            }
            field("Allocateable Qty."; AllocateableQty_G)
            {
                BlankZero = true;
                Caption = 'Quantity Allocateable';
                DecimalPlaces = 0 : 2;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    var
        PickingProposalHeader_LT: Record "Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        AllocateableQty_G := 0;
        if PickingProposalHeader_LT.Get("Document No.") then
            AllocateableQty_G := PickingProposalMgt_LC.GetMaxQuantityToAllocate("Location Code", "Item No.", "Variant Code");
    end;

    var
        AllocateableQty_G: Decimal;
}

