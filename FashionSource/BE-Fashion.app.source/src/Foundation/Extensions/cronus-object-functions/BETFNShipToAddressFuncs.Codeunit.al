/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232558 "BET FN Ship To Address Funcs"
{
    Access = Public;

    /// <summary>
    /// CheckIfDeletionIsAllowed.
    /// </summary>
    /// <param name="ShiptoAddress_PT">VAR Record "Ship-to Address".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure CheckIfDeletionIsAllowed(var ShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        FashionCheckMgt_LC: Codeunit "BET FN Fashion Check Mgt";
        RecRefToCheck_LTR: RecordRef;
    begin
        // Übernommen aus TAB222 "Ship-to Address" - OnDelete().
        RecRefToCheck_LTR.GetTable(ShiptoAddress_PT);
        FashionCheckMgt_LC.CheckDelete(RecRefToCheck_LTR);
    end;

    /// <summary>
    /// ThrowErrorOnRename.
    /// </summary>
    /// <param name="ShiptoAddress_PT">VAR Record "Ship-to Address".</param>
    /// <param name="xShiptoAddress_PT">VAR Record "Ship-to Address".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure ThrowErrorOnRename(var ShiptoAddress_PT: Record "Ship-to Address"; var xShiptoAddress_PT: Record "Ship-to Address"; RunTrigger_P: Boolean)
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // Übernommen aus TAB222 "Ship-to Address" - OnRename().
        Error(RenameNotAllowedErr);
    end;

    procedure UpdateDistributionCenter_FN(var ShiptoAddress_PT: Record "Ship-to Address")
    var
        DestinationCustomer_LT: Record Customer;
        CustomerStructureMgt_LC: Codeunit "BET FN Customer Structure Mgt";
    begin
        ShiptoAddress_PT.TestField("BET FN Src Shp To Addr Cust No", '');
        ShiptoAddress_PT.TestField("BET FN Source Ship To Code", '');
        ShiptoAddress_PT.Modify();

        if ShiptoAddress_PT."BET FN Distribution Center" then begin
            //2. Ebene
            DestinationCustomer_LT.Reset();
            DestinationCustomer_LT.SetRange("BET FN Head Establishment No", ShiptoAddress_PT."Customer No.");
            if DestinationCustomer_LT.FindSet() then
                repeat
                    if DestinationCustomer_LT."No." <> ShiptoAddress_PT."Customer No." then
                        CustomerStructureMgt_LC.SetDCAddress(DestinationCustomer_LT);
                until DestinationCustomer_LT.Next() = 0;

            //3. Ebene
            DestinationCustomer_LT.Reset();
            DestinationCustomer_LT.SetRange("BET FN Organization Unit No", ShiptoAddress_PT."Customer No.");
            if DestinationCustomer_LT.FindSet() then
                repeat
                    if DestinationCustomer_LT."No." <> ShiptoAddress_PT."Customer No." then
                        CustomerStructureMgt_LC.SetDCAddress(DestinationCustomer_LT);
                until DestinationCustomer_LT.Next() = 0;
        end else
            CustomerStructureMgt_LC.DeleteDCAddress(ShiptoAddress_PT);
    end;
}

