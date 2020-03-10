page 5232717 "Picking Proposal"
{
    // BEDAV USC 29.10.14 - SubPageLink bei FactBox Picking Proposal Details ergänzt
    // beterna MTH 28.09.18 Filter von Template übernehmen

    Caption = 'Picking Proposal';
    PageType = Document;
    SourceTable = "Picking Proposal Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; "No.")
                {

                    trigger OnAssistEdit()
                    begin
                        if AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Description)
                {
                }
                field("Pick. Prop. Template Code"; "Pick. Prop. Template Code")
                {
                }
                field("Max. Outst. Amount Filter"; "Max. Outst. Amount Filter")
                {
                    BlankZero = true;
                    Editable = StatusOpenEditable_G;
                }
                field("Allocation sequence"; "Allocation sequence")
                {
                    Editable = AllocationSequenceEditable_G;

                    trigger OnValidate()
                    begin
                        SetVisibleSubform();
                        CurrPage.Update();
                    end;
                }
                field("Whs. Shipments for User"; "Whs. Shipments for User")
                {
                }
                field(Status; Status)
                {
                }
            }
            part(PickingProposalCustOrderSub; "Picking Prpsl. CustOrder Subf.")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.");
                Visible = CustOrderVisible_G;
            }
            part(PickingProposalOrderSub; "Picking Prpsl. Order Subf.")
            {
                SubPageLink = "Document No." = FIELD("No.");
                SubPageView = SORTING("Document No.");
                Visible = OrderVisible_G;
            }
            group(Information)
            {
                Caption = 'Information';
                field("Creation Date"; "Creation Date")
                {
                }
                field("Created by User"; "Created by User")
                {
                }
                field("Selected Filter"; "Selected Filter")
                {
                    Editable = false;
                }
                field("Created From Batch"; "Created From Batch")
                {
                }
            }
        }
        area(factboxes)
        {
            part(Control5079204; "Picking Proposal Details")
            {
                SubPageLink = "No." = FIELD("No.");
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
        area(navigation)
        {
            group("Picking Proposal")
            {
                Caption = 'Picking Proposal';
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Picking Proposal Statistics";
                    RunPageLink = "No." = FIELD("No.");
                    ShortCutKey = 'F7';
                }
                separator(Action1140032)
                {
                }
                action("Whse. Shipments")
                {
                    Caption = 'Whse. Shipments';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Warehouse Shipment List";
                    RunPageLink = "Allocation Document No." = FIELD("No.");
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
                    Caption = 'Picking Proposal Preselection';
                    Image = PostedInventoryPick;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Picking Proposal Item Presel.";
                    RunPageLink = "Picking Proposal No." = FIELD("No.");
                }
                action("Set Filters")
                {
                    Caption = 'Set Filters';
                    Image = GetSourceDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PickingProposalHeader_LT: Record "Picking Proposal Header";
                        PickingProposalPresFilter_LT: Record "Picking Proposal Pres. Filter";
                        PickingProposalBatchSetup_LT: Record "Picking Proposal Batch Setup";
                        PickingProposalPreselection_LR: Report "Picking Proposal Preselection";
                        PickingProposalMgt_LC: Codeunit "Picking Proposal Mgt.";
                        NotFinishedDocsContinueQst: Label 'There exist not finished documents. Continue anyway?';
                    begin
                        PickingProposalHeader_LT.Reset();
                        PickingProposalHeader_LT.SetFilter("No.", '<>%1', "No.");
                        PickingProposalHeader_LT.SetFilter(Status, '<>%1', PickingProposalHeader_LT.Status::Finished);
                        if not PickingProposalHeader_LT.IsEmpty() then
                            if not Confirm(NotFinishedDocsContinueQst) then
                                exit;

                        Clear(PickingProposalPreselection_LR);

                        // beterna MTH 28.09.18...
                        if "Pick. Prop. Template Code" <> '' then begin
                            PickingProposalBatchSetup_LT.Get("Pick. Prop. Template Code");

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
                    Caption = 'Finish';
                    Image = ReleaseDoc;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        PickingProposalMgt_GC.FinishPickingProposal(Rec, true);
                    end;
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
        "Allocation sequence" := "Allocation sequence"::"Order     Sort:Priority/Order Date";
    end;

    var
        PickingProposalMgt_GC: Codeunit "Picking Proposal Mgt.";
        [InDataSet]
        AllocationSequenceEditable_G: Boolean;
        [InDataSet]
        StatusOpenEditable_G: Boolean;
        [InDataSet]
        CustOrderVisible_G: Boolean;
        [InDataSet]
        OrderVisible_G: Boolean;

    [Scope('OnPrem')]
    procedure SetupForm()
    begin
        StatusOpenEditable_G := Status = Status::Open;

        if Status in [Status::Open, Status::"Preselection created"] then
            AllocationSequenceEditable_G := true
        else
            AllocationSequenceEditable_G := false;
    end;

    [Scope('OnPrem')]
    procedure SetVisibleSubform()
    begin
        case "Allocation sequence" of
            "Allocation sequence"::"Customer+Order     Sort: Max. Shipment Amount":
                begin
                    CustOrderVisible_G := true;
                    OrderVisible_G := false;
                end;
            "Allocation sequence"::"Order     Sort:Priority/Order Date":
                begin
                    CustOrderVisible_G := false;
                    OrderVisible_G := true;
                end;
        end;
    end;
}

