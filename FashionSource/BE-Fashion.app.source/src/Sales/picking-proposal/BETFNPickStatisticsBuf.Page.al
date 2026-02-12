/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5581086 "BET FN Pick Statistics Buf"
{

    Caption = 'Picking Statistics';
    PageType = List;
    SourceTable = "BET FN Pick Statistics Buf";
    SourceTableTemporary = true;
    UsageCategory = None;
    ApplicationArea = All;
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    Extensible = true;
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Style = Strong;
                    StyleExpr = Rec."Colour Code" = '';
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run Code"; Rec."Size Run Code")
                {
                }
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Temp. Quantity"; Rec."Temp. Quantity")
                {
                    Caption = 'Delivery Accuracy';
                    Visible = false;
                }
                field("Qty. Order"; Rec."Qty. Order")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(0); // QtyOrder
                    end;
                }
                field("Qty. Whse. Shipment"; Rec."Qty. Whse. Shipment")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(1); // QtyWhseShipment
                    end;
                }
                field("Qty. Allocated"; Rec."Qty. Allocated")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(2); // QtyAllocated
                    end;
                }
                field("Qty. Not Allocated"; Rec."Qty. Not Allocated")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(3); // QtyNotAllocated
                    end;
                }
                field("Qty. Allocate 100%"; Rec."Qty. Allocate 100%")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(4); // QtyAllocate100Percent
                    end;
                }
                field("Qty. Allocate Threshold Value"; Rec."Qty. Allocate Threshold Value")
                {
                    trigger OnDrillDown()
                    begin
                        DrillDownPickingProposalLines(5); // QtyAllocateThresholdValue
                    end;
                }
            }
        }
    }

    local procedure DrillDownPickingProposalLines(FilterType: Option QtyOrder,QtyWhseShipment,QtyAllocated,QtyNotAllocated,QtyAllocate100Percent,QtyAllocateThresholdValue)
    var
        PickingProposalLine: Record "BET FN Picking Proposal Line";
    begin
        // Set base filters
        PickingProposalLine.SetRange("Document No.", Rec."Document No.");
        PickingProposalLine.SetRange("Item No.", Rec."Item No.");
        PickingProposalLine.SetRange("Size Run Code", Rec."Size Run Code");

        // Conditionally filter by colour code
        if Rec."Colour Code" <> '' then
            PickingProposalLine.SetRange("Colour Code", Rec."Colour Code");

        // Apply field-specific filters
        case FilterType of
            FilterType::QtyWhseShipment:
                PickingProposalLine.SetFilter("Outst. Qty. in Whse. Shipment", '<>%1', 0);
            FilterType::QtyAllocated:
                PickingProposalLine.SetFilter(Quantity, '>%1', 0);
            FilterType::QtyNotAllocated:
                PickingProposalLine.SetFilter("Qty. not allocated", '>%1', 0);
            FilterType::QtyAllocate100Percent:
                PickingProposalLine.SetRange("Delivery Accuracy Item/Colour", 100);
            FilterType::QtyAllocateThresholdValue:
                if Rec."Threshold Value" > 0 then
                    PickingProposalLine.SetFilter("Delivery Accuracy Item/Colour", '>=%1', Rec."Threshold Value");
        end;

        Page.RunModal(Page::"BET FN Picking Proposal Lines", PickingProposalLine);
    end;
}
