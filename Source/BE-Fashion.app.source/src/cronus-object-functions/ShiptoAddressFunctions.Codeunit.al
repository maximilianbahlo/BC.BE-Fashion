codeunit 5232558 "Ship-to Address Functions"
{
    // beterna KWE 22.08.2019 - angelegt


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure OnBeforeDelete_FN(var ShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        FashionCheckMgt_LC: Codeunit "Fashion Check Mgt.";
        CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
        RecRefToCheck_LTR: RecordRef;
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB222 "Ship-to Address" - OnDelete().
        // BEDAV SF 16.02.16...
        RecRefToCheck_LTR.GetTable(ShiptoAddress_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
        // ...BEDAV SF 16.02.16

        CustomerStructureMgt_LC.DeleteDCAdress(ShiptoAddress_PT);  // BEDAV SF 14.03.16
    end;

    [Scope('OnPrem')]
    procedure OnBeforeRename_FN(var ShiptoAddress_PT: Record "Ship-to Address"; var xShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB222 "Ship-to Address" - OnRename().
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeModify_FN(var ShiptoAddress_PT: Record "Ship-to Address"; var xShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
        CannotModifyAddressErr: Label 'You can´t modify the Address at this Customer. \ For modifying the Address you have to use Customer %1.', Comment = '%1';
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB222 "Ship-to Address" - OnModify().
        // Fashion BEDAV SF 14.03.16
        with ShiptoAddress_PT do begin
            if "Source Ship-to-Addr. Cust. No." <> '' then
                Error(CannotModifyAddressErr, "Source Ship-to-Addr. Cust. No.");

            if "Distribution Center" then
                CustomerStructureMgt_LC.UpdateDCAddress(ShiptoAddress_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsert_FN(var ShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        CustomerStructureMgt_LC: Codeunit "Customer Structure Mgt.";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB 222 "Ship-to Address" - OnInsert().
        CustomerStructureMgt_LC.InsertNewShipToAddress(ShiptoAddress_PT);  // Fashion BEDAV SF 14.03.16
    end;
}

