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

    layout
    {
        area(content)
        {
            field("Item No."; "Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No.';
            }
            field("Item No. 2"; "Item No. 2")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No. 2.';
            }
            field("Colour Code"; "Colour Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour Code.';
            }
            field("Size Run Code"; "Size Run Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run Code.';
            }
            field(Size; Size)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
            }
            field(Quantity; Quantity)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Quantity.';
            }
            field("Source Quantity"; "Source Quantity")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Source Quantity.';
            }
            field("Outst. Qty. in Whse. Shipment"; "Outst. Qty. in Whse. Shipment")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Outstanding Quantity in Warehouse Shipment.';
            }
            field("Qty. not allocated"; "Qty. not allocated")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the quantity that is not allocated.';
            }
            field("Allocateable Qty."; AllocateableQty_G)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Allocateable Quantity.';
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
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        AllocateableQty_G := 0;
        if PickingProposalHeader_LT.Get("Document No.") then
            AllocateableQty_G := PickingProposalMgt_LC.GetMaxQuantityToAllocate("Location Code", "Item No.", "Variant Code");
    end;

    var
        AllocateableQty_G: Decimal;
}

