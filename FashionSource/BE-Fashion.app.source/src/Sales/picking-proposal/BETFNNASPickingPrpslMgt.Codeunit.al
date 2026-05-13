/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
codeunit 5407734 "BET FN NAS Picking Prpsl Mgt"
{
    TableNo = "Job Queue Entry";
    Access = Public;
    Permissions = tabledata "Job Queue Entry" = r,
                  tabledata "BET FN Picking Proposal Header" = rmi,
                      tabledata "BET FN Picking Proposal Presel" = r,
                      tabledata "BET FN Picking Prpsl Bat Setup" = rm,
                      tabledata "BET FN Picking Prpsl Pres Fltr" = r;

    trigger OnRun()
    begin
        if Rec."Parameter String" <> '' then
            ProcessPickingProposalBatchFromParameterString(Rec."Parameter String")
        else
            ProcessPickingProposalBatch();
    end;

    procedure ProcessPickingProposalBatch()
    var
        PickPropBatchSetup_LT: Record "BET FN Picking Prpsl Bat Setup";
    begin
        // laeuft ueber T. 'Picking Proposal Batch Setup' und fuehrt fur jedes aktive hinterlegte
        // Setup Fkt. PickingProposalMgt_LC.StartAllocationWithPreselect u. .StartCreateWhsShpWithPresel aus.

        PickPropBatchSetup_LT.Reset();
        PickPropBatchSetup_LT.SetCurrentKey(Sequence, Active);
        PickPropBatchSetup_LT.SetRange(Active, true);
        PickPropBatchSetup_LT.SetRange(NextDocumentDate, 0D, WorkDate());
        if PickPropBatchSetup_LT.FindSet() then
            repeat
                CreateProcessPickingProposal(PickPropBatchSetup_LT, true);
            until PickPropBatchSetup_LT.Next() = 0;
    end;

    local procedure ProcessPickingProposalBatchFromParameterString(ParameterString: Text)
    var
        PickPropBatchSetup: Record "BET FN Picking Prpsl Bat Setup";
        SetupCode: Code[10];
        SetupCodeMissingErr: Label 'The job queue parameter string must contain a picking proposal batch setup code.';
    begin
        SetupCode := CopyStr(DelChr(ParameterString, '<>'), 1, MaxStrLen(SetupCode));
        if SetupCode = '' then
            Error(SetupCodeMissingErr);

        PickPropBatchSetup.Get(SetupCode);
        PickPropBatchSetup.TestField(Active, true);
        CreateProcessPickingProposal(PickPropBatchSetup, true);
    end;

    procedure FinishPickPropHeadersWithBatchSetupCode(SetupCode_PT: Code[10])
    var
        PickPropHeader2_LT: Record "BET FN Picking Proposal Header";
        PickPropHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
    begin
        //schliesst vorhandene Picking Proposal Belege für Setup Code ab.

        PickPropHeader_LT.Reset();
        PickPropHeader_LT.SetRange("Pick. Prop. Template Code", SetupCode_PT);
        PickPropHeader_LT.SetFilter(PickPropHeader_LT.Status, '<>%1', PickPropHeader_LT.Status::Finished);
        if PickPropHeader_LT.FindSet(true) then
            repeat
                Clear(PickingProposalMgt_LC);
                PickPropHeader2_LT.Get(PickPropHeader_LT."No.");
                PickingProposalMgt_LC.FinishPickingProposal(PickPropHeader2_LT, false);
            until PickPropHeader_LT.Next() = 0;
    end;

    procedure CreateProcessPickingProposal(PickPropBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup"; FromNAS_P: Boolean)
    var
        PickPropHeader_LT: Record "BET FN Picking Proposal Header";
        PickPropPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalPresFilter_LT: Record "BET FN Picking Prpsl Pres Fltr";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        AutomaticRunTxt: Label 'Automatic run %1', Comment = '%1';
        CancelledByUserErr: Label 'Canceled by user.';
        StartBatchFunctionManuallyQst: Label 'Do you want to start the batch function for type %1 manually?\Continue?', Comment = '%1';
    begin
        if not FromNAS_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(StartBatchFunctionManuallyQst, PickPropBatchSetup_PT.Code), true) then
                Error(CancelledByUserErr);
        // Abschliessen vorhandener Belege mit gleichem Batch-Zyklus
        FinishPickPropHeadersWithBatchSetupCode(PickPropBatchSetup_PT.Code);

        // Header mit den Setup-Filtern erstellen
        PickPropHeader_LT.Init();
        PickPropHeader_LT."No." := '';
        PickPropHeader_LT.Insert(true);
        PickPropHeader_LT."Pick. Prop. Template Code" := PickPropBatchSetup_PT.Code;
        PickPropHeader_LT.Description := StrSubstNo(AutomaticRunTxt, PickPropBatchSetup_PT.Code);
        PickPropHeader_LT."Allocation sequence" := PickPropHeader_LT."Allocation sequence"::"Order sorted by Priority and Order Date";
        PickPropHeader_LT."Created From Batch" := true;
        ApplyBatchSetupToPickingProposalHeader(PickPropHeader_LT, PickPropBatchSetup_PT);
        PickPropHeader_LT.Modify();

        // Filter setzen
        Clear(PickingProposalMgt_LC);
        PickingProposalMgt_LC.SetPreselectionFilterFromTemplate(PickingProposalPresFilter_LT, PickPropBatchSetup_PT);

        // Vorschlag ausführen
        PickingProposalMgt_LC.Preselection(PickingProposalPresFilter_LT, PickPropHeader_LT, false, '', '', '');

        PickPropPreselection_LT.Reset();
        PickPropPreselection_LT.SetRange("Document No.", PickPropHeader_LT."No.");
        if not PickPropPreselection_LT.IsEmpty() then begin

            // CallAllocationProposalCompleteDoc
            PickPropPreselection_LT.FindFirst();
            Clear(PickingProposalMgt_LC);
            PickingProposalMgt_LC.SetSkipAskConfirm(true);
            PickingProposalMgt_LC.StartAllocationWithPreselect(PickPropHeader_LT, PickPropPreselection_LT);

            // CreateWhseShptWithPreselection --> Freigabe WA erfolgt durch Sachbearbeiter
            if PickPropBatchSetup_PT."Processing Type" = PickPropBatchSetup_PT."Processing Type"::"Alloc. Prop. and Create Whse. Shipments" then begin
                PickingProposalMgt_LC.SetPercentValueToCreateWarehouseShipment(PickPropBatchSetup_PT."Create Whse.Ship start at %");
                PickingProposalMgt_LC.CreateWhseShptWithPreselection(PickPropHeader_LT, PickPropPreselection_LT);
            end;

            // Automatically Release all Created Whse Shipments
            if PickPropBatchSetup_PT."Processing Type" = PickPropBatchSetup_PT."Processing Type"::"Alloc. Prop. and Create and Release Whse. Shipments" then begin
                PickingProposalMgt_LC.SetPercentValueToCreateWarehouseShipment(PickPropBatchSetup_PT."Create Whse.Ship start at %");
                PickingProposalMgt_LC.CreateWhseShptWithPreselection(PickPropHeader_LT, PickPropPreselection_LT);
                PickingProposalMgt_LC.ReleaseCreatedWarehouseShipments(PickPropHeader_LT);
            end;
        end;

        PickPropBatchSetup_PT.IncreaseDocumentDate(PickPropBatchSetup_PT);
        PickPropBatchSetup_PT."Last Executing" := CurrentDateTime();
        PickPropBatchSetup_PT.Modify();

        if (PickPropBatchSetup_PT."Processing Type" = PickPropBatchSetup_PT."Processing Type"::"Alloc. Prop. and Create Whse. Shipments")
            or (PickPropBatchSetup_PT."Processing Type" = PickPropBatchSetup_PT."Processing Type"::"Alloc. Prop. and Create and Release Whse. Shipments") then begin
            PickingProposalMgt_LC.FinishAllocation(PickPropHeader_LT);
            PickingProposalMgt_LC.FinishPickingProposal(PickPropHeader_LT, false);
        end;
    end;

    local procedure ApplyBatchSetupToPickingProposalHeader(var PickingProposalHeader: Record "BET FN Picking Proposal Header"; PickingPrpslBatSetup: Record "BET FN Picking Prpsl Bat Setup")
    begin
        PickingProposalHeader.Validate("Threshold Value", PickingPrpslBatSetup."Threshold Value");
        PickingProposalHeader.Validate("Use Threshold Value", PickingPrpslBatSetup."Use Threshold Value");
    end;
}

