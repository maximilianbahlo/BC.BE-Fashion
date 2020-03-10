page 5232720 "Picking Prpsl. Order Subf."
{
    // BEDAV FD 26.01.17 Felder Sperrcode und Beschreibung eingeblendet

    Caption = 'Picking Proposal Preselection';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Picking Proposal Preselection";
    SourceTableView = SORTING("Document No.", "Line No.", "Line Type");

    layout
    {
        area(content)
        {
            repeater(Control5079232)
            {
                FreezeColumn = "Sell-to Name";
                ShowCaption = false;
                field("Line Type"; "Line Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("No."; "No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = NoEmphasize;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = SelltoCustomerNoEmphasize;
                }
                field("Sell-to Name"; "Sell-to Name")
                {
                    Visible = SelltoNameVisible;
                }
                field(Description; Description)
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = DescriptionEmphasize;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    Editable = false;
                }
                field("Logistic Special Handling"; "Logistic Special Handling")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Allocation Comment"; "Allocation Comment")
                {
                    Visible = false;
                }
                field("Shipping Agent"; "Shipping Agent")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Agent Name"; "Shipping Agent Name")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Shipping Advice"; "Shipping Advice")
                {
                    Editable = false;
                    Visible = false;
                }
                field(Priority; Priority)
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Block Allocation"; "Block Allocation")
                {

                    trigger OnValidate()
                    begin
                        BlockAllocationOnAfterValidate();
                    end;
                }
                field("Blocking Code"; "Blocking Code")
                {
                }
                field("Blocking Code Description"; "Blocking Code Description")
                {
                }
                field("Order Date"; "Order Date")
                {
                    Editable = false;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    Editable = false;
                }
                field("Fixed Shipment Date"; "Fixed Shipment Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Outstanding Amount (LCY)"; "Outstanding Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = OutstandingAmountLCYEmphasize;
                }
                field("Max. Shipment Quantity"; "Max. Shipment Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Visible = MaxShipmentQuantityVisible;
                }
                field("Max. Shipment Amount (LCY)"; "Max. Shipment Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = MaxShipmentAmountLCYEmphasize;
                    Visible = MaxShipmentAmountLCYVisible;
                }
                field(Allocated; Allocated)
                {
                    Editable = false;
                }
                field("Allocable Quantity"; "Allocable Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Allocable Amount (LCY)"; "Allocable Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field(Allocable; Allocable_G)
                {
                    Caption = 'Allocatable Amount (LCY) %';
                    ExtendedDatatype = Ratio;
                }
                field("Not complete Allocated"; "Not complete Allocated")
                {
                    Editable = false;
                }
                field("Not Allocable Quantity"; "Not Allocable Quantity")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Not Allocable Amount (LCY)"; "Not Allocable Amount (LCY)")
                {
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                    Editable = false;
                }
                field("Whs. Shipment created"; "Whs. Shipment created")
                {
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
                    Caption = 'Allocatable Detail';
                    Image = View;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "Picking Proposal Lines";
                    RunPageLink = "Document No." = FIELD("Document No.");
                }
            }
            group("<Action1906587504>")
            {
                Caption = 'F&unctions';
                Image = "Action";
                action("<Action1906493804>")
                {
                    Caption = 'Allocation Proposal';
                    Image = AutofillQtyToHandle;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CallAllocationProposal();
                    end;
                }
                action("<Action1905476504>")
                {
                    Caption = 'Reset Allocation Proposal';
                    Image = DeleteQtyToHandle;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CallResetAllocationProposal();
                    end;
                }
                action("<Action1903441304>")
                {
                    Caption = 'Create Warehouse Shipments';
                    Image = NewWarehouseShipment;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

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
                action("<Action1903701704>")
                {
                    Caption = 'Sales Order Lines';
                    Image = SourceDocLine;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        CallSalesOrderLines();
                    end;
                }
                action("<Action1905137104>")
                {
                    Caption = 'Allocable Detail';
                    Image = View;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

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
        CurrPage.Editable("Line Type" = "Line Type"::"Sales Order")
    end;

    trigger OnAfterGetRecord()
    var
        PickingProposalHeader_LT: Record "Picking Proposal Header";
    begin
        Allocable_G := 0;
        if PickingProposalHeader_LT.Get("Document No.") then
            // beterna CLI 21.10.19...
            // if PickingProposalHeader_LT."Allocation sequence" =
            // PickingProposalHeader_LT."Allocation sequence"::"2"
            // then begin
            //     if "Max. Shipment Amount (LCY)" <> 0 then
            //         Allocable_G := Round("Allocable Amount (LCY)" * 10000 / "Max. Shipment Amount (LCY)", 1);
            // end else begin
            // ...beterna CLI 21.10.19    
                if "Outstanding Amount (LCY)" <> 0 then
                    Allocable_G := Round("Allocable Amount (LCY)" * 10000 / "Outstanding Amount (LCY)", 1);
            // end;  // beterna CLI 21.10.19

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

    [Scope('OnPrem')]
    procedure GetSelectedLines(var PickingProposalPreselection_PT: Record "Picking Proposal Preselection")
    begin
        Clear(PickingProposalPreselection_PT);
        CurrPage.SetSelectionFilter(PickingProposalPreselection_PT);
    end;

    [Scope('OnPrem')]
    procedure SetupForm()
    var
        PickingProposalHeader_LT: Record "Picking Proposal Header";
    begin
        Clear(PickingProposalHeader_LT);
        if PickingProposalHeader_LT.Get("Document No.") and (PickingProposalHeader_LT."Allocation sequence" =
        PickingProposalHeader_LT."Allocation sequence"::"Order     Sort:Priority/Order Date")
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

    [Scope('OnPrem')]
    procedure CallAllocationProposal()
    var
        PickingProposalPreselection_LT: Record "Picking Proposal Preselection";
        PickingProposalHeader_LT: Record "Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.StartAllocationWithPreselect(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    [Scope('OnPrem')]
    procedure CallResetAllocationProposal()
    var
        PickingProposalPreselection_LT: Record "Picking Proposal Preselection";
        PickingProposalHeader_LT: Record "Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.DeleteAllocationFromPreselect(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    [Scope('OnPrem')]
    procedure CallCreateWhseShipment()
    var
        PickingProposalPreselection_LT: Record "Picking Proposal Preselection";
        PickingProposalHeader_LT: Record "Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        PickingProposalPreselection_LT.FindFirst();
        PickingProposalHeader_LT.Get(PickingProposalPreselection_LT."Document No.");
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.StartCreateWhsShpWithPresel(PickingProposalHeader_LT, PickingProposalPreselection_LT);
    end;

    [Scope('OnPrem')]
    procedure CallSalesOrderLines()
    var
        PickingProposalPreselection_LT: Record "Picking Proposal Preselection";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
    begin
        if not PreselectionSubActive_G then
            exit;

        GetSelectedLines(PickingProposalPreselection_LT);
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.ShowSalesLineFromPresel(PickingProposalPreselection_LT);
    end;

    [Scope('OnPrem')]
    procedure CallAllocableDetail()
    var
        PickingProposalPreselection_LT: Record "Picking Proposal Preselection";
        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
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
        if "Line Type" = "Line Type"::Customer then
            NoEmphasize := true
        else
            NoEmphasize := false;
    end;

    local procedure SelltoCustomerNoOnFormat()
    begin
        if "Line Type" = "Line Type"::Customer then
            SelltoCustomerNoEmphasize := true
        else
            SelltoCustomerNoEmphasize := false;
    end;

    local procedure DescriptionOnFormat()
    begin
        if "Line Type" = "Line Type"::Customer then
            DescriptionEmphasize := true
        else
            DescriptionEmphasize := false;
    end;

    local procedure OutstandingAmountLCYOnFormat()
    begin
        if "Line Type" = "Line Type"::Customer then
            OutstandingAmountLCYEmphasize := true;
    end;

    local procedure MaxShipmentAmountLCYOnFormat()
    begin
        if "Line Type" = "Line Type"::Customer then
            MaxShipmentAmountLCYEmphasize := true;
    end;
}

