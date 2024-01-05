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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Pick. Prop. Template Code"; Rec."Pick. Prop. Template Code")
                {
                    ToolTip = 'Specifies the Picking Proposal Template Code.';
                }
                field("Max. Outst. Amount Filter"; Rec."Max. Outst. Amount Filter")
                {
                    ToolTip = 'Specifies the filter for the maximum outstanding amount.';
                    BlankZero = true;
                    Editable = StatusOpenEditable_G;
                }
                field("Allocation sequence"; Rec."Allocation sequence")
                {
                    ToolTip = 'Specifies the Allocation sequence.';
                    Editable = AllocationSequenceEditable_G;

                    trigger OnValidate()
                    begin
                        SetVisibleSubform();
                        CurrPage.Update();
                    end;
                }
                field("Whs. Shipments for User"; Rec."Whs. Shipments for User")
                {
                    LookupPageId = "User Lookup";
                    ToolTip = 'Specifies the user.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
            }
            part(PickingProposalCustOrderSub; "BET FN PickgPrpsl CustOrd Subp")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                Visible = CustOrderVisible_G;
            }
            part(PickingProposalOrderSub; "BET FN Pickg Prpsl Order Subp")
            {
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                Visible = OrderVisible_G;
            }
            group(Information)
            {
                Caption = 'Information';
                field("Creation Date"; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Created by User"; Rec."Created by User")
                {
                    ToolTip = 'Specifies the creating user.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Selected Filter"; Rec."Selected Filter")
                {
                    ToolTip = 'Specifies the Selected Filter.';
                    Editable = false;
                }
                field("Created From Batch"; Rec."Created From Batch")
                {
                    ToolTip = 'Specifies if the Document has been created from a batch process.';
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
                action("Kom. Vorschl. Input")
                {
                    Caption = 'Picking Proposal Preselection';
                    ToolTip = 'Picking Proposal Preselection';
                    Image = PostedInventoryPick;
                    Visible = false;
                    Enabled = false;
                    RunObject = page "BET FN Pickg Prpsl Item Presel";
                    RunPageLink = "Picking Proposal No." = field("No.");
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22616 Pending removal - action will be replaced by new action Pick. Prop. Preselection';
                    ObsoleteTag = '21.3';
                }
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
                        IF Not IsHandled then begin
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
                        end;
                        CurrPage.Update();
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

#pragma warning disable AL0432
                actionref("Kom. Vorschl. Input_Promoted"; "Kom. Vorschl. Input")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#22616 Pending removal - action will be replaced by new action Pick. Prop. Preselection';
                    ObsoleteTag = '21.3';
                }
#pragma warning restore AL0432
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
        AllocationSequenceEditable_G: Boolean;
        CustOrderVisible_G: Boolean;
        OrderVisible_G: Boolean;
        StatusOpenEditable_G: Boolean;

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

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartPickingProposalPreselection(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var IsHandled: Boolean)
    begin
    end;
}

