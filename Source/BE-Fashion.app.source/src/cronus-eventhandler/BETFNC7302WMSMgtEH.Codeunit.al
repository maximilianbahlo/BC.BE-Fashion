/// <summary>
/// Codeunit contains event subscribers for codeunit 7302 "WMS Management".
/// Modules: [cronus-object-functions] [advice] [transfer-customer] [innercompany-posting]
/// </summary>
codeunit 5407790 "BET FN C7302WMSMgtEH"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeCheckItemJnlLineFieldChange, '', false, false)]
    local procedure OnBeforeCheckItemJnlLineFieldChange(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; CurrentFieldCaption: Text[30]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.SetIsHandled_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeCheckItemJnlLineLocation, '', false, false)]
    local procedure OnBeforeCheckItemJnlLineLocation(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions]
        WMSManagementFunctions_LC.SetIsHandled_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeCheckUserIsWhseEmployee, '', false, false)]
    local procedure OnBeforeCheckUserIsWhseEmployee(Location: Record Location; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Enable/Disable whse. employee check.
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeGetAllowedLocation, '', false, false)]
    local procedure OnBeforeGetAllowedLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Enable/Disable whse. employee check.
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeGetDefaultLocation, '', false, false)]
    local procedure OnBeforeGetDefaultLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Enable/Disable whse. employee check.
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnBeforeLocationIsAllowed, '', false, false)]
    local procedure OnBeforeLocationIsAllowed(LocationCode: Code[10]; var LocationAllowed: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
    begin
        // [cronus-object-functions] Enable/Disable whse. employee check.
        WMSManagementFunctions_LC.LocationIsAllowed_FN(LocationAllowed);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnInitWhseJnlLineCopyFromItemJnlLine, '', false, false)]
    local procedure OnInitWhseJnlLineCopyFromItemJnlLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; ItemJournalLine: Record "Item Journal Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "BET FN Warehouse Jnl Ln Funcs";
    begin
        // [cronus-object-functions]
        WhseJnlLineFunctions_LC.InsertFNFieldsFromItemJnlLine(WarehouseJournalLine, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnShowSourceDocLine, '', false, false)]
    local procedure OnShowSourceDocLine(SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; SourceLineNo: Integer; SourceSubLineNo: Integer)
    var
        AdviceMgt_LC: Codeunit "BET FN Advice Mgt";
    begin
        // [advice] Lookup advice lines.
        AdviceMgt_LC.RunAdviceLinesLookup(SourceType, SourceSubType, SourceNo, SourceLineNo, SourceSubLineNo);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"WMS Management", OnAfterSetZoneAndBins, '', false, false)]
    local procedure OnAfterSetZoneAndBins(var WarehouseJournalLine: Record "Warehouse Journal Line"; ItemJournalLine: Record "Item Journal Line"; Location: Record Location; Bin: Record Bin)
    var
        InnercompanyPostingMgt: Codeunit "BET FN Innercompany Post Mgt";
    begin
        // [transfer-customer] [innercompany-posting]
        InnercompanyPostingMgt.SetBinOnSalesInvoiceLine(WarehouseJournalLine, ItemJournalLine, Location, Bin);
    end;
}

