codeunit 50526 "BET FN Create Posting"
{
    trigger OnRun()
    begin
        SetPostingGroupSetup();
        CreateInventoryPostingGroups();
        SetupAdviceProcess();
        CreateInventoryPostingSetup();
    end;

    /// <summary>
    /// Sets posting group setup
    /// </summary>
    local procedure SetPostingGroupSetup()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        // update Fashion Setup
        BETFNFashionSetup.Get();
        BETFNFashionSetup."PostWithemptGen.Bus.PosGr.allo" := true;
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Sets up advice process
    /// </summary>
    local procedure SetupAdviceProcess()
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup."Dif. AdviceGenB. Posting Group" := 'INLAND';
        BETFNFashionSetup."Dif. Advice Reason Code" := 'AVISDIFF';
        BETFNFashionSetup.Modify();
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo inventory posting groups
    /// </summary>
    /// <param name="InventoryPostingGroup"></param>
    /// <param name="InvPostGroupCode"></param>
    /// <param name="Description"></param>
    local procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group"; InvPostGroupCode: Code[20]; Description: Text[50])
    begin
        InventoryPostingGroup.Init();
        InventoryPostingGroup.Code := InvPostGroupCode;
        InventoryPostingGroup.Description := Description;
        InventoryPostingGroup.Insert(true);
    end;

    /// <summary>
    /// Creates fashion inventory posting groups
    /// </summary>
    local procedure CreateInventoryPostingGroups()
    var
        InventoryPostingGroup: Record "Inventory Posting Group";
    begin
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '1', 'Handelsware');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '2', 'Eigenproduktion');
        Clear(InventoryPostingGroup);
        CreateInventoryPostingGroup(InventoryPostingGroup, '3', '2erial');
    end;

    /// <summary>
    /// Creates BE-terna Fashion Demo inventory posting setup
    /// </summary>
    /// <param name="CustomerPostingGroup"></param>
    /// <param name="CustPostGrCode"></param>
    /// <param name="Desc"></param>
    local procedure CreateInvtPostingSetup(var InventoryPostingSetup: Record "Inventory Posting Setup"; LocationCode: Code[10]; InventoryPostingGroupCode: Code[20]; InventoryAcc: Code[20]; InventoryAccInterim: Code[20]; WIPAcc: Code[20]; MatVarAcc: Code[20]; CapVarAcc: Code[20]; SubVarAcc: Code[20]; CapOverVarAcc: Code[20]; MfgOverVarAcc: Code[20])
    begin
        InventoryPostingSetup.Init();
        InventoryPostingSetup."Location Code" := LocationCode;
        InventoryPostingSetup."Invt. Posting Group Code" := InventoryPostingGroupCode;
        InventoryPostingSetup.Validate("Inventory Account", InventoryAcc);
        InventoryPostingSetup.Validate("Inventory Account (Interim)", InventoryAccInterim);
        InventoryPostingSetup."WIP Account" := WIPAcc;
        InventoryPostingSetup."Material Variance Account" := MatVarAcc;
        InventoryPostingSetup."Capacity Variance Account" := CapVarAcc;
        InventoryPostingSetup."Subcontracted Variance Account" := SubVarAcc;
        InventoryPostingSetup."Cap. Overhead Variance Account" := CapOverVarAcc;
        InventoryPostingSetup."Mfg. Overhead Variance Account" := MfgOverVarAcc;
        InventoryPostingSetup.Insert();
    end;

    /// <summary>
    /// Creates fashion inventory posting setup
    /// </summary>
    local procedure CreateInventoryPostingSetup()
    var
        InventoryPostingSetup: Record "Inventory Posting Setup";
    begin
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '01A', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '02', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#101', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#102', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');

        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '1', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '2', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
        Clear(InventoryPostingSetup);
        CreateInvtPostingSetup(InventoryPostingSetup, '#103', '3', '3982', '3985', '7050', '5090', '5091', '5092', '5093', '5094');
    end;
}