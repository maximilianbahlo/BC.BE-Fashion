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
}

