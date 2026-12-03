/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232720 "BET FN Pickg Prpsl Order Subp"
{

    Caption = 'Picking Proposal Preselection';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Picking Proposal Presel";
    SourceTableView = sorting("Document No.", "Line No.", "Line Type");
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Proposal Header" = r,
        tabledata "BET FN Picking Proposal Presel" = r;

    layout
    {
        area(Content)
        {
            repeater(Control5079232)
            {
                FreezeColumn = "Sell-to Name";
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = NoEmphasize;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = SelltoCustomerNoEmphasize;
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    Visible = SelltoNameVisible;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    Editable = false;
                }
                field("Logistic Special Handling"; Rec."Logistic Special Handling")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Allocation Comment"; Rec."Allocation Comment")
                {
                    Visible = false;
                }
                field("Shipping Agent"; Rec."Shipping Agent")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Advice"; Rec."Shipping Advice")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Priority; Rec.Priority)
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Block Allocation"; Rec."Block Allocation")
                {
                }
                field("Blocking Code"; Rec."Blocking Code")
                {
                }
                field("Blocking Code Description"; Rec."Blocking Code Description")
                {
                }
                field("Order Date"; Rec."Order Date")
                {
                    Editable = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    Editable = false;
                }
                field("Fixed Shipment Date"; Rec."Fixed Shipment Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = OutstandingAmountLCYEmphasize;
                }
                field("Max. Shipment Quantity"; Rec."Max. Shipment Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = MaxShipmentQuantityVisible;
                }
                field("Max. Shipment Amount (LCY)"; Rec."Max. Shipment Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = MaxShipmentAmountLCYEmphasize;
                    Visible = MaxShipmentAmountLCYVisible;
                }
                field(Allocated; Rec.Allocated)
                {
                    Editable = false;
                }
                field("Allocable Quantity"; Rec."Allocable Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Allocable Amount (LCY)"; Rec."Allocable Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field(Allocable; Allocable_G)
                {
                    ToolTip = 'Specifies the Allocable.';
                    Caption = 'Allocatable Amount (LCY) %';
                    ExtendedDatatype = Ratio;
                }
                field("Completely Allocated"; Rec."Completely Allocated")
                {
                    Editable = false;
                }
                field("Not complete Allocated"; Rec."Not complete Allocated")
                {
                    Editable = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Complete Allocated.';
                    ObsoleteTag = '29.0';
                    Visible = false;
                }
                field("Not Allocable Quantity"; Rec."Not Allocable Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Not Allocable Amount (LCY)"; Rec."Not Allocable Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Whs. Shipment created"; Rec."Whs. Shipment created")
                {
                    Editable = false;
                }
                field("No. of Colours"; Rec."No. of Colours")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }
                field("MinDeliveryAccuracyItem/Colour"; Rec."MinDeliveryAccuracyItem/Colour")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }
                field("No. of Colours 100 %"; Rec."No. of Colours 100 %")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }
                field("Qty. Allocate 100%"; Rec."Qty. Allocate 100%")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }
                field("No. of Colours Threshold Value"; Rec."No. of Colours Threshold Value")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }

                field("Qty. Allocate Threshold Value"; Rec."Qty. Allocate Threshold Value")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = ThresholdFieldsVisible_G;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group("Picking Proposal")
            {
                Caption = 'Picking Proposal';
                action("Allocatable Detail")
                {
                    Caption = 'Allocatable Detail';
                    ToolTip = 'Allocatable Detail';
                    Image = View;
                    RunObject = page "BET FN Picking Proposal Lines";
                    RunPageLink = "Document No." = field("Document No.");
                }
            }
            group("Functions Group")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Allocation Proposal")
                {
                    Caption = 'Allocation Proposal';
                    ToolTip = 'Allocation Proposal.';
                    Image = AutofillQtyToHandle;

                    trigger OnAction()
                    begin
                        CallAllocationProposal();
                    end;
                }
                action("Reset Allocation Proposal")
                {
                    Caption = 'Reset Allocation Proposal';
                    ToolTip = 'Reset Allocation Proposal.';
                    Image = DeleteQtyToHandle;

                    trigger OnAction()
                    begin
                        CallResetAllocationProposal();
                    end;
                }
                action("Create Warehouse Shipments")
                {
                    Caption = 'Create Warehouse Shipments';
                    ToolTip = 'Create Warehouse Shipments.';
                    Image = NewWarehouseShipment;

                    trigger OnAction()
                    begin
                        CallCreateWhseShipment();
                    end;
                }
            }
            group("Line Functions Group")
            {
                Caption = 'Line';
                Image = Line;
                action("Sales Order Lines")
                {
                    Caption = 'Sales Order Lines';
                    ToolTip = 'Sales Order Lines.';
                    Image = SourceDocLine;

                    trigger OnAction()
                    begin
                        CallSalesOrderLines();
                    end;
                }
                action("Allocable Detail")
                {
                    Caption = 'Allocable Detail';
                    ToolTip = 'Allocable Detail.';
                    Image = View;

                    trigger OnAction()
                    begin
                        CallAllocableDetail();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.Editable(Rec."Line Type" = Rec."Line Type"::"Sales Order")
    end;

    trigger OnAfterGetRecord()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
    begin
        Allocable_G := 0;
        ThresholdFieldsVisible_G := false;
        if PickingProposalHeader_LT.Get(Rec."Document No.") then begin
            // statt:
            // if PickingProposalHeader_LT."Allocation sequence" =
            // PickingProposalHeader_LT."Allocation sequence"::"2"
            // then begin
            //     if "Max. Shipment Amount (LCY)" <> 0 then
            //         Allocable_G := Round("Allocable Amount (LCY)" * 10000 / "Max. Shipment Amount (LCY)", 1);
            // end else begin
            //   if "Outstanding Amount (LCY)" <> 0 then
            //     Allocable_G := Round("Allocable Amount (LCY)" * 10000 / "Outstanding Amount (LCY)",1);
            // end;
            if Rec."Outstanding Amount (LCY)" <> 0 then
                Allocable_G := Round(Rec."Allocable Amount (LCY)" * 10000 / Rec."Outstanding Amount (LCY)", 1);

            ThresholdFieldsVisible_G := PickingProposalHeader_LT."Threshold Value" <> 0;
            Rec.SetRange("Threshold Value Filter");
            if PickingProposalHeader_LT."Threshold Value" > 0 then
                Rec.SetFilter("Threshold Value Filter", '>=%1', PickingProposalHeader_LT."Threshold Value");
            Rec.CalcFields("MinDeliveryAccuracyItem/Colour", "Qty. Allocate 100%", "Qty. Allocate Threshold Value");
        end;

        NoOnFormat();
        SelltoCustomerNoOnFormat();
        DescriptionOnFormat();
        OutstandingAmountLCYOnFormat();
        MaxShipmentAmountLCYOnFormat();
    end;

    trigger OnInit()
    begin
        SelltoNameVisible := true;
    end;

    trigger OnOpenPage()
    begin
        OnActivateForm();
    end;

    var
        DescriptionEmphasize: Boolean;
        MaxShipmentAmountLCYEmphasize: Boolean;
        MaxShipmentAmountLCYVisible: Boolean;
        MaxShipmentQuantityVisible: Boolean;
        NoEmphasize: Boolean;
        OutstandingAmountLCYEmphasize: Boolean;
        PreselectionSubActive_G: Boolean;
        SelltoCustomerNoEmphasize: Boolean;
        SelltoNameVisible: Boolean;
        ThresholdFieldsVisible_G: Boolean;
        Allocable_G: Decimal;

    procedure GetSelectedLines(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    begin
        Clear(PickingProposalPreselection_PT);
        CurrPage.SetSelectionFilter(PickingProposalPreselection_PT);
    end;

    procedure SetupForm()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
    begin
        Clear(PickingProposalHeader_LT);
        if PickingProposalHeader_LT.Get(Rec."Document No.") and (PickingProposalHeader_LT."Allocation sequence" =
        PickingProposalHeader_LT."Allocation sequence"::"Order sorted by Priority and Order Date")
        then begin
            SelltoNameVisible := true;
            MaxShipmentQuantityVisible := false;
            MaxShipmentAmountLCYVisible := false;
        end else begin
            SelltoNameVisible := false;
            MaxShipmentQuantityVisible := true;
            MaxShipmentAmountLCYVisible := true;
        end;
    end;

    procedure CallAllocationProposal()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.StartAllocationWithPreselect(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    procedure CallResetAllocationProposal()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.DeleteAllocationFromPreselect(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    procedure CallCreateWhseShipment()
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.CreateWhseShptWithPreselection(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    procedure CallSalesOrderLines()
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.ShowSalesLineFromPresel(PickingProposalPreselection_LT);
    end;

    procedure CallAllocableDetail()
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.ShowPickPropLinesFromPresel(PickingProposalPreselection_LT, 2);  // show all
    end;

    local procedure OnActivateForm()
    begin
        PreselectionSubActive_G := true;
    end;

    local procedure NoOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Customer then
            NoEmphasize := true
        else
            NoEmphasize := false;
    end;

    local procedure SelltoCustomerNoOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Customer then
            SelltoCustomerNoEmphasize := true
        else
            SelltoCustomerNoEmphasize := false;
    end;

    local procedure DescriptionOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Customer then
            DescriptionEmphasize := true
        else
            DescriptionEmphasize := false;
    end;

    local procedure OutstandingAmountLCYOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Customer then
            OutstandingAmountLCYEmphasize := true;
    end;

    local procedure MaxShipmentAmountLCYOnFormat()
    begin
        if Rec."Line Type" = Rec."Line Type"::Customer then
            MaxShipmentAmountLCYEmphasize := true;
    end;
}
