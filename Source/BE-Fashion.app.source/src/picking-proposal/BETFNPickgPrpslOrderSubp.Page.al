/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232720 "BET FN Pickg Prpsl Order Subp"
{
    // BEDAV FD 26.01.17 Felder Sperrcode und Beschreibung eingeblendet

    Caption = 'Picking Proposal Preselection';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Picking Proposal Presel";
    SourceTableView = SORTING("Document No.", "Line No.", "Line Type");

    layout
    {
        area(content)
        {
            repeater(Control5079232)
            {
                FreezeColumn = "Sell-to Name";
                ShowCaption = false;
                field("Line Type"; Rec."Line Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line Type.';
                    Editable = false;
                    Visible = false;
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = NoEmphasize;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = SelltoCustomerNoEmphasize;
                }
                field("Sell-to Name"; Rec."Sell-to Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Name.';
                    Visible = SelltoNameVisible;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                    Editable = false;
                }
                field("Logistic Special Handling"; Rec."Logistic Special Handling")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Logistic Special Handling.';
                    Editable = false;
                    Visible = false;
                }
                field("Allocation Comment"; Rec."Allocation Comment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation Comment.';
                    Visible = false;
                }
                field("Shipping Agent"; Rec."Shipping Agent")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent.';
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Agent Name"; Rec."Shipping Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Advice"; Rec."Shipping Advice")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Advice.';
                    Editable = false;
                    Visible = false;
                }
                field(Priority; Rec.Priority)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Priority.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Block Allocation"; Rec."Block Allocation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Block Allocation.';

                    trigger OnValidate()
                    begin
                        BlockAllocationOnAfterValidate();
                    end;
                }
                field("Blocking Code"; Rec."Blocking Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blocking Code.';
                }
                field("Blocking Code Description"; Rec."Blocking Code Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Blocking Code Description.';
                }
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Editable = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Editable = false;
                }
                field("Fixed Shipment Date"; Rec."Fixed Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Fixed Shipment Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Outstanding Amount (LCY)"; Rec."Outstanding Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Amount (LCY).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = OutstandingAmountLCYEmphasize;
                }
                field("Max. Shipment Quantity"; Rec."Max. Shipment Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Max. Shipment Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = MaxShipmentQuantityVisible;
                }
                field("Max. Shipment Amount (LCY)"; Rec."Max. Shipment Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Max. Shipment Amount (LCY).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = MaxShipmentAmountLCYEmphasize;
                    Visible = MaxShipmentAmountLCYVisible;
                }
                field(Allocated; Rec.Allocated)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocated.';
                    Editable = false;
                }
                field("Allocable Quantity"; Rec."Allocable Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocable Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Allocable Amount (LCY)"; Rec."Allocable Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocable Amount (LCY).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field(Allocable; Allocable_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocable.';
                    Caption = 'Allocatable Amount (LCY) %';
                    ExtendedDatatype = Ratio;
                }
                field("Not complete Allocated"; Rec."Not complete Allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not complete Allocated.';
                    Editable = false;
                }
                field("Not Allocable Quantity"; Rec."Not Allocable Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Allocable Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Not Allocable Amount (LCY)"; Rec."Not Allocable Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Allocable Amount (LCY).';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Whs. Shipment created"; Rec."Whs. Shipment created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whs. Shipment created.';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Picking Proposal")
            {
                Caption = 'Picking Proposal';
                action("Allocatable Detail")
                {
                    ApplicationArea = All;
                    Caption = 'Allocatable Detail';
                    Tooltip = 'Allocatable Detail';
                    Image = View;
                    RunObject = Page "BET FN Picking Proposal Lines";
                    RunPageLink = "Document No." = FIELD("Document No.");
                }
            }
            group("<Action1906587504>")
            {
                Caption = 'F&unctions';
                Image = "Action";
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Functions Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("<Action1906493804>")
                {
                    ApplicationArea = All;
                    Caption = 'Allocation Proposal';
                    Tooltip = 'Allocation Proposal';
                    Image = AutofillQtyToHandle;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Allocation Proposal';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallAllocationProposal();
                    end;
                }
                action("<Action1905476504>")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Allocation Proposal';
                    Tooltip = 'Reset Allocation Proposal';
                    Image = DeleteQtyToHandle;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Reset Allocation Proposal';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallResetAllocationProposal();
                    end;
                }
                action("<Action1903441304>")
                {
                    ApplicationArea = All;
                    Caption = 'Create Warehouse Shipments';
                    Tooltip = 'Create Warehouse Shipments';
                    Image = NewWarehouseShipment;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Create Warehouse Shipments';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallCreateWhseShipment();
                    end;
                }
            }
            group("Functions Group")
            {
                Caption = 'Functions';
                Image = "Action";
                action("Allocation Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Allocation Proposal';
                    Tooltip = 'Allocation Proposal.';
                    Image = AutofillQtyToHandle;

                    trigger OnAction()
                    begin
                        CallAllocationProposal();
                    end;
                }
                action("Reset Allocation Proposal")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Allocation Proposal';
                    Tooltip = 'Reset Allocation Proposal.';
                    Image = DeleteQtyToHandle;

                    trigger OnAction()
                    begin
                        CallResetAllocationProposal();
                    end;
                }
                action("Create Warehouse Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Create Warehouse Shipments';
                    Tooltip = 'Create Warehouse Shipments.';
                    Image = NewWarehouseShipment;

                    trigger OnAction()
                    begin
                        CallCreateWhseShipment();
                    end;
                }
            }
            group("<Action1907935204>")
            {
                Caption = '&Line';
                Image = Line;
                ObsoleteState = Pending;
                ObsoleteReason = '#23233 - Pending removal - group will be replaced by new group Line Functions Group';
                ObsoleteTag = '21.4';
                Visible = false;
                Enabled = false;
                action("<Action1903701704>")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Lines';
                    Tooltip = 'Sales Order Lines';
                    Image = SourceDocLine;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Sales Order Lines';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallSalesOrderLines();
                    end;
                }
                action("<Action1905137104>")
                {
                    ApplicationArea = All;
                    Caption = 'Allocable Detail';
                    Tooltip = 'Allocable Detail';
                    Image = View;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#23233 - Pending removal - action will be replaced by new action Allocable Detail';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;

                    trigger OnAction()
                    begin
                        CallAllocableDetail();
                    end;
                }
            }
            group("Line Functions Group")
            {
                Caption = 'Line';
                Image = Line;
                action("Sales Order Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Sales Order Lines';
                    Tooltip = 'Sales Order Lines.';
                    Image = SourceDocLine;

                    trigger OnAction()
                    begin
                        CallSalesOrderLines();
                    end;
                }
                action("Allocable Detail")
                {
                    ApplicationArea = All;
                    Caption = 'Allocable Detail';
                    Tooltip = 'Allocable Detail.';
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
        if PickingProposalHeader_LT.Get(Rec."Document No.") then
            // beterna CLI 07.05.2020 #1363...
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
        // ...beterna CLI 07.05.2020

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
        Allocable_G: Decimal;
        PreselectionSubActive_G: Boolean;
        [InDataSet]
        NoEmphasize: Boolean;
        [InDataSet]
        SelltoCustomerNoEmphasize: Boolean;
        [InDataSet]
        DescriptionEmphasize: Boolean;
        [InDataSet]
        OutstandingAmountLCYEmphasize: Boolean;
        [InDataSet]
        MaxShipmentAmountLCYEmphasize: Boolean;
        [InDataSet]
        SelltoNameVisible: Boolean;
        [InDataSet]
        MaxShipmentQuantityVisible: Boolean;
        [InDataSet]
        MaxShipmentAmountLCYVisible: Boolean;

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
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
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
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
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
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.StartCreateWhsShpWithPresel(PickingProposalHeader_LT, PickingProposalPreselection_LT);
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

    local procedure BlockAllocationOnAfterValidate()
    begin
        CurrPage.Update();
    end;

    local procedure OnDeactivateForm()
    begin
        PreselectionSubActive_G := false;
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

