/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232717 "BET FN Picking Proposal"
{

    Caption = 'Picking Proposal';
    PageType = Document;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN Picking Proposal Header" = r,
        tabledata "BET FN Picking Prpsl Bat Setup" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
                }
                field("Max. Outst. Amount Filter"; Rec."Max. Outst. Amount Filter")
                {
                    BlankZero = true;
                    Editable = StatusOpenEditable_G;
                }
                field("Allocation sequence"; Rec."Allocation sequence")
                {
                    Editable = AllocationSequenceEditable_G;

                    trigger OnValidate()
                    begin
                        SetVisibleSubform();
                    end;
                }
                field("Split by Shipment Date"; Rec."Split by Shipment Date")
                {
                    Editable = StatusOpenEditable_G;
                }
                field("Whs. Shipments for User"; Rec."Whs. Shipments for User")
                {
                    LookupPageId = "User Lookup";
                }
                field("Threshold Value"; Rec."Threshold Value")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("Threshold Value Filter", '>=%1', Rec."Threshold Value");
                        Rec.CalcFields("Qty. Allocate 100%", "Qty. Allocate Threshold Value");
                        CurrPage.Update(true);
                    end;
                }
                field("Use Threshold Value"; Rec."Use Threshold Value")
                {
                    Editable = UseThresholdValueEditable_G;
                }
                field(Status; Rec.Status)
                {
                }
            }
            part(PickingProposalCustOrderSub; "BET FN PickgPrpsl CustOrd Subp")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                Visible = CustOrderVisible_G;
                UpdatePropagation = Both;
            }
            part(PickingProposalOrderSub; "BET FN Pickg Prpsl Order Subp")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                Visible = OrderVisible_G;
                UpdatePropagation = Both;
            }
            group(Information)
            {
                Caption = 'Information';
                field("Selected Filter"; Rec."Selected Filter")
                {
                    Editable = false;
                }
                field("Created From Batch"; Rec."Created From Batch")
                {
                }
                field("No. of Orders Fully Allocated"; Rec."No. of Orders Fully Allocated")
                {
                }
                field("No. of Orders Partly Allocated"; Rec."No. of Orders Partly Allocated")
                {
                }
                field("No. of Orders Not Allocated"; Rec."No. of Orders Not Allocated")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079204; "BET FN Picking Proposal Dtls")
            {
                SubPageLink = "No." = field("No.");
            }
            systempart(Control5079203; Links)
            {
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("Picking Proposal")
            {
                Caption = 'Picking Proposal';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    ToolTip = 'Statistics';
                    Image = Statistics;
                    RunObject = page "BET FN Picking Proposal Stats";
                    RunPageLink = "No." = field("No.");
                    ShortcutKey = 'F7';
                }
                action("Item Statistics")
                {
                    Caption = 'Item Picking Statistic';
                    ToolTip = 'Show item statistics for the picking proposal';
                    Image = ItemAvailability;

                    trigger OnAction()
                    begin
                        ShowItemStatistics();
                    end;
                }
                action("Item Colour Statistics")
                {
                    Caption = 'Item Colour Picking Statistic';
                    ToolTip = 'Show item colour statistics for the picking proposal';
                    Image = ItemVariant;

                    trigger OnAction()
                    begin
                        ShowItemColourStatistics();
                    end;
                }
                separator(Action1140032)
                {
                }
                action("Whse. Shipments")
                {
                    Caption = 'Whse. Shipments';
                    ToolTip = 'Whse. Shipments';
                    Image = View;
                    RunObject = page "Warehouse Shipment List";
                    RunPageLink = "BET FN Allocation Document No" = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';

                action("Pick. Prop. Preselection")
                {
                    Caption = 'Picking Proposal Preselection';
                    ToolTip = 'Picking Proposal Preselection';
                    Image = PostedInventoryPick;
                    RunObject = page "BET FN Pickg Prpsl Item Presel";
                    RunPageLink = "Picking Proposal No." = field("No.");
                }
                action("Set Filters")
                {
                    Caption = 'Set Filters';
                    ToolTip = 'Set Filters';
                    Image = GetSourceDoc;

                    trigger OnAction()
                    var
                        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
                        PickingProposalBatchSetup_LT: Record "BET FN Picking Prpsl Bat Setup";
                        PickingProposalPresFilter_LT: Record "BET FN Picking Prpsl Pres Fltr";
                        PickingProposalPreselection_LR: Report "BET FN Picking Proposal Presel";
                        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                        ConfirmManagement: Codeunit "Confirm Management";
                        NotFinishedDocsContinueQst: Label 'There exist not finished documents. Continue anyway?';
                        IsHandled: Boolean;
                    begin
                        PickingProposalHeader_LT.Reset();
                        PickingProposalHeader_LT.SetFilter("No.", '<>%1', Rec."No.");
                        PickingProposalHeader_LT.SetFilter(Status, '<>%1', PickingProposalHeader_LT.Status::Finished);
                        if not PickingProposalHeader_LT.IsEmpty() then
                            if not ConfirmManagement.GetResponse(NotFinishedDocsContinueQst, false) then
                                exit;

                        Clear(PickingProposalPreselection_LR);
                        OnBeforeStartPickingProposalPreselection(Rec, IsHandled);
                        if not IsHandled then begin
                            if Rec."Pick. Prop. Template Code" <> '' then begin
                                PickingProposalBatchSetup_LT.Get(Rec."Pick. Prop. Template Code");

                                Clear(PickingProposalMgt_LC);
                                PickingProposalMgt_LC.SetPreselectionFilterFromTemplate(PickingProposalPresFilter_LT, PickingProposalBatchSetup_LT);

                                PickingProposalPreselection_LR.SetTableView(PickingProposalPresFilter_LT);
                            end;

                            PickingProposalPreselection_LR.SetPickPropHeader(Rec);
                            PickingProposalPreselection_LR.RunModal();
                        end;
                        CurrPage.Update(false);
                    end;
                }
                separator(Action1119402002)
                {
                }
                action("Allocation Proposal (all lines)")
                {
                    ApplicationArea = All;
                    Caption = 'Allocation Proposal (all lines)';
                    ToolTip = 'Allocation Proposal for all lines';
                    Image = AutofillQtyToHandle;

                    trigger OnAction()
                    begin
                        CallAllocationProposalAll();
                    end;
                }
                action("Create Warehouse Shipments (all lines)")
                {
                    ApplicationArea = All;
                    Caption = 'Create Warehouse Shipments (all lines)';
                    ToolTip = 'Create Warehouse Shipments for all lines';
                    Image = NewWarehouseShipment;

                    trigger OnAction()
                    begin
                        CallCreateWhseShipmentAll();
                    end;
                }
                separator(Action1119402001)
                {
                }
                action(Finish)
                {
                    Caption = 'Finish';
                    ToolTip = 'Finish';
                    Image = ReleaseDoc;

                    trigger OnAction()
                    begin
                        PickingProposalMgt_GC.FinishPickingProposal(Rec, true);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Pick. Prop. Preselection_Promoted"; "Pick. Prop. Preselection")
                {
                }
                actionref("Set Filters_Promoted"; "Set Filters")
                {
                }
                actionref("Allocation Proposal (all lines)_Promoted"; "Allocation Proposal (all lines)")
                {
                }
                actionref("Create Warehouse Shipments (all lines)_Promoted"; "Create Warehouse Shipments (all lines)")
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
                actionref(Statistics_Promoted; Statistics)
                {
                }
                actionref("Item Statistics_Promoted"; "Item Statistics")
                {
                }
                actionref("Item Colour Statistics_Promoted"; "Item Colour Statistics")
                {
                }
                actionref("Whse. Shipments_Promoted"; "Whse. Shipments")
                {
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetupForm();
        SetVisibleSubform();
    end;

    trigger OnInit()
    begin
        StatusOpenEditable_G := true;
        AllocationSequenceEditable_G := true;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Allocation sequence" := Rec."Allocation sequence"::"Order sorted by Priority and Order Date";
    end;

    var
        PickingProposalMgt_GC: Codeunit "BET FN Picking Proposal Mgt";
        AllocationSequenceEditable_G: Boolean;
        CustOrderVisible_G: Boolean;
        OrderVisible_G: Boolean;
        StatusOpenEditable_G: Boolean;
        UseThresholdValueEditable_G: Boolean;

    procedure SetupForm()
    begin
        StatusOpenEditable_G := Rec.Status = Rec.Status::Open;

        if Rec.Status in [Rec.Status::Open, Rec.Status::"Preselection created"] then
            AllocationSequenceEditable_G := true
        else
            AllocationSequenceEditable_G := false;

        UseThresholdValueEditable_G := Rec."Threshold Value" <> 0;
    end;

    procedure SetVisibleSubform()
    begin
        CustOrderVisible_G := false;
        OrderVisible_G := false;

        case Rec."Allocation sequence" of
            Rec."Allocation sequence"::"Customer and Order sorted by Max Shipment Amount":
                begin
                    CustOrderVisible_G := true;
                    OrderVisible_G := false;
                end;
            Rec."Allocation sequence"::"Order sorted by Priority and Order Date":
                begin
                    CustOrderVisible_G := false;
                    OrderVisible_G := true;
                end;
            else
                OnSetVisibleSubformCaseAllocationSequence(this.Rec, this.CustOrderVisible_G, this.OrderVisible_G);
        end;
    end;

    local procedure ShowItemStatistics()
    var
        TempBETFNPickStatisticsBuf: Record "BET FN Pick Statistics Buf" temporary;
        PickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        PickingProposalMgt.FillItemPickingStatistic(TempBETFNPickStatisticsBuf, Rec, false);
        Page.RunModal(Page::"BET FN Pick Statistics Buf", TempBETFNPickStatisticsBuf);
    end;

    local procedure ShowItemColourStatistics()
    var
        TempBETFNPickStatisticsBuf: Record "BET FN Pick Statistics Buf" temporary;
        PickingProposalMgt: Codeunit "BET FN Picking Proposal Mgt";
    begin
        PickingProposalMgt.FillItemPickingStatistic(TempBETFNPickStatisticsBuf, Rec, true);
        Page.RunModal(Page::"BET FN Pick Statistics Buf", TempBETFNPickStatisticsBuf);
    end;

    local procedure CallAllocationProposalAll()
    begin
        if PickingProposalMgt_GC.StartAllocationWithPreselectAll(Rec) then
            CurrPage.Update(false);
    end;

    local procedure CallCreateWhseShipmentAll()
    begin
        if PickingProposalMgt_GC.CreateWhseShptWithPreselectionAll(Rec) then
            CurrPage.Update(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartPickingProposalPreselection(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnSetVisibleSubformCaseAllocationSequence(var Rec: Record "BET FN Picking Proposal Header"; var CustOrderVisible: Boolean; var OrderVisible: Boolean)
    begin
    end;
}

