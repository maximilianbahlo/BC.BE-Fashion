/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
page 5232717 "BET FN Picking Proposal"
{
    // BEDAV USC 29.10.14 - SubPageLink bei FactBox Picking Proposal Details ergänzt
    // beterna MTH 28.09.18 Filter von Template übernehmen

    Caption = 'Picking Proposal';
    PageType = Document;
    SourceTable = "BET FN Picking Proposal Header";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Picking Proposal Template Code.';
                }
                field("Max. Outst. Amount Filter"; Rec."Max. Outst. Amount Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the filter for the maximum outstanding amount.';
                    BlankZero = true;
                    Editable = StatusOpenEditable_G;
                }
                field("Allocation sequence"; Rec."Allocation sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allocation sequence.';
                    Editable = AllocationSequenceEditable_G;

                    trigger OnValidate()
                    begin
                        SetVisibleSubform();
                        CurrPage.Update();
                    end;
                }
                field("Whs. Shipments for User"; Rec."Whs. Shipments for User")
                {
                    ApplicationArea = All;
                    LookupPageID = "User Lookup";
                    Tooltip = 'Specifies the user.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
            }
            part(PickingProposalCustOrderSub; "BET FN PickgPrpsl CustOrd Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.");
                Visible = CustOrderVisible_G;
            }
            part(PickingProposalOrderSub; "BET FN Pickg Prpsl Order Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.");
                Visible = OrderVisible_G;
            }
            group(Information)
            {
                Caption = 'Information';
                field("Creation Date"; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Creation Date.';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the creating user.';
                }
                field("Selected Filter"; Rec."Selected Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Selected Filter.';
                    Editable = false;
                }
                field("Created From Batch"; Rec."Created From Batch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created from a batch process.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "BET FN Picking Proposal Dtls")
            {
                ApplicationArea = All;
                SubPageLink = "No." = FIELD("No.");
            }
            systempart(Control5079203; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control5079200; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Picking Proposal")
            {
                Caption = 'Picking Proposal';
                action(Statistics)
                {
                    ApplicationArea = All;
                    Caption = 'Statistics';
                    Tooltip = 'Statistics';
                    Image = Statistics;
                    RunObject = Page "BET FN Picking Proposal Stats";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                separator(Action1140032)
                {
                }
                action("Whse. Shipments")
                {
                    ApplicationArea = All;
                    Caption = 'Whse. Shipments';
                    Tooltip = 'Whse. Shipments';
                    Image = View;
                    RunObject = Page "Warehouse Shipment List";
                    RunPageLink = "BET FN Allocation Document No" = FIELD("No.");
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Kom. Vorschl. Input")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Preselection';
                    Tooltip = 'Picking Proposal Preselection';
                    Image = PostedInventoryPick;
                    Visible = false;
                    Enabled = false;
                    RunObject = Page "BET FN Pickg Prpsl Item Presel";
                    RunPageLink = "Picking Proposal No." = FIELD("No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22616 Pending removal - action will be replaced by new action Pick. Prop. Preselection';
                    ObsoleteTag = '21.3';
                }
                action("Pick. Prop. Preselection")
                {
                    ApplicationArea = All;
                    Caption = 'Picking Proposal Preselection';
                    Tooltip = 'Picking Proposal Preselection';
                    Image = PostedInventoryPick;
                    RunObject = Page "BET FN Pickg Prpsl Item Presel";
                    RunPageLink = "Picking Proposal No." = FIELD("No.");
                }
                action("Set Filters")
                {
                    ApplicationArea = All;
                    Caption = 'Set Filters';
                    Tooltip = 'Set Filters';
                    Image = GetSourceDoc;

                    trigger OnAction()
                    var
                        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
                        PickingProposalPresFilter_LT: Record "BET FN Picking Prpsl Pres Fltr";
                        PickingProposalBatchSetup_LT: Record "BET FN Picking Prpsl Bat Setup";
                        PickingProposalPreselection_LR: Report "BET FN Picking Proposal Presel";
                        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
                        NotFinishedDocsContinueQst: Label 'There exist not finished documents. Continue anyway?';
                    begin
                        PickingProposalHeader_LT.Reset();
                        PickingProposalHeader_LT.SetFilter("No.", '<>%1', Rec."No.");
                        PickingProposalHeader_LT.SetFilter(Status, '<>%1', PickingProposalHeader_LT.Status::Finished);
                        if not PickingProposalHeader_LT.IsEmpty() then
                            if not Confirm(NotFinishedDocsContinueQst) then
                                exit;

                        Clear(PickingProposalPreselection_LR);

                        // beterna MTH 28.09.18...
                        if Rec."Pick. Prop. Template Code" <> '' then begin
                            PickingProposalBatchSetup_LT.Get(Rec."Pick. Prop. Template Code");

                            Clear(PickingProposalMgt_LC);
                            PickingProposalMgt_LC.SetPreselectionFilterFromTemplate(PickingProposalPresFilter_LT, PickingProposalBatchSetup_LT);

                            PickingProposalPreselection_LR.SetTableView(PickingProposalPresFilter_LT);
                        end;
                        // ...beterna MTH 28.09.18

                        PickingProposalPreselection_LR.SetPickPropHeader(Rec);
                        PickingProposalPreselection_LR.RunModal();

                        CurrPage.Update();
                    end;
                }
                separator(Action1119402001)
                {
                }
                action(Finish)
                {
                    ApplicationArea = All;
                    Caption = 'Finish';
                    Tooltip = 'Finish';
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

                actionref("Kom. Vorschl. Input_Promoted"; "Kom. Vorschl. Input")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22616 Pending removal - action will be replaced by new action Pick. Prop. Preselection';
                    ObsoleteTag = '21.3';
                }
                actionref("Pick. Prop. Preselection_Promoted"; "Pick. Prop. Preselection")
                {
                }
                actionref("Set Filters_Promoted"; "Set Filters")
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
                actionref(Statistics_Promoted; Statistics)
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
        [InDataSet]
        AllocationSequenceEditable_G: Boolean;
        [InDataSet]
        StatusOpenEditable_G: Boolean;
        [InDataSet]
        CustOrderVisible_G: Boolean;
        [InDataSet]
        OrderVisible_G: Boolean;

    procedure SetupForm()
    begin
        StatusOpenEditable_G := Rec.Status = Rec.Status::Open;

        if Rec.Status in [Rec.Status::Open, Rec.Status::"Preselection created"] then
            AllocationSequenceEditable_G := true
        else
            AllocationSequenceEditable_G := false;
    end;

    procedure SetVisibleSubform()
    begin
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
        end;
    end;
}

