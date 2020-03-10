codeunit 5407790 C_7302_WMSManagement_EH
{
    // beterna CLI 21.03.19 Objekt erstellt, Code-Isolierung: FN-Code aus COD7302 ausgelagert
    // beterna CLI 15.05.19 - Subscriber auf Standard-Event aus zukünftigem Release umgestellt


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeCheckItemJnlLineFieldChange', '', false, false)]
    local procedure OnBeforeCheckItemJnlLineFieldChange(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; CurrentFieldCaption: Text[30]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.SetIsHandled_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeCheckItemJnlLineLocation', '', false, false)]
    local procedure OnBeforeCheckItemJnlLineLocation(var ItemJournalLine: Record "Item Journal Line"; var xItemJournalLine: Record "Item Journal Line"; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.SetIsHandled_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeCheckUserIsWhseEmployee', '', false, false)]
    local procedure OnBeforeCheckUserIsWhseEmployee(Location: Record Location; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeGetAllowedLocation', '', false, false)]
    local procedure OnBeforeGetAllowedLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeGetDefaultLocation', '', false, false)]
    local procedure OnBeforeGetDefaultLocation(var LocationCode: Code[10]; var IsHandled: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.CheckWhseEmployee_FN(IsHandled);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnBeforeLocationIsAllowed', '', false, false)]
    local procedure OnBeforeLocationIsAllowed(LocationCode: Code[10]; var LocationAllowed: Boolean)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.LocationIsAllowed_FN(LocationAllowed);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnInitWhseJnlLineCopyFromItemJnlLine', '', false, false)]
    local procedure OnInitWhseJnlLineCopyFromItemJnlLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; ItemJournalLine: Record "Item Journal Line")
    var
        WhseJnlLineFunctions_LC: Codeunit "Whse.-Jnl.-Line Functions";
    begin
        // beterna CLI 15.05.19
        WhseJnlLineFunctions_LC.InsertFashionFieldsFromItemJnlLine_FN(WarehouseJournalLine, ItemJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, 7302, 'OnShowSourceDocLine', '', false, false)]
    local procedure OnShowSourceDocLine(SourceType: Integer; SourceSubType: Option; SourceNo: Code[20]; SourceLineNo: Integer; SourceSubLineNo: Integer)
    var
        WMSManagementFunctions_LC: Codeunit "WMS Management Functions";
    begin
        // beterna CLI 15.05.19
        WMSManagementFunctions_LC.RunAdviceLinesLookup_FN(SourceType, SourceSubType, SourceNo, SourceLineNo, SourceSubLineNo);
    end;
}

