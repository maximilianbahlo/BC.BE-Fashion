namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Purchases.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595115 CommPurchLineSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterInsertEvent, '', false, false)]
    local procedure "Purchase Line_OnAfterInsertEvent"(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [commission] Create sales commission lines for purchase line.
                RecRef.GetTable(Rec);
                CommissionLineMgrResolver.GetPurchaseLineMgr().CreateLines(RecRef);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterDeleteEvent, '', false, false)]
    local procedure "Purchase Line_OnAfterDeleteEvent"(var Rec: Record "Purchase Line"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete sales commission lines for purchase line.
            RecRef.GetTable(Rec);
            CommissionLineMgrResolver.GetPurchaseLineMgr().DeleteForLine(RecRef);
        end;
    end;

    #region Legacy-to-Successor bridge
#pragma warning disable AL0432
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "BET FN Commission Code", false, false)]
    local procedure "Purchase Line_OnAfterValidateEvent_BET FN Commission Code"(var Rec: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // Sync legacy -> successor
#pragma warning disable PC0037 // copied value, TableRelation re-check not wanted
        Rec."BETFN Commission Code" := Rec."BET FN Commission Code";
#pragma warning restore PC0037
        RecRef.GetTable(Rec);
        CommissionLineMgrResolver.GetPurchaseLineMgr().UpdateOnFieldChange(CopyStr(Rec.FieldCaption("BETFN Commission Code"), 1, 100), RecRef);
    end;
#pragma warning restore AL0432
    #endregion

    #region Successor-to-Legacy bridge
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "BET FN Agent No", false, false)]
    local procedure "Purchase Line_OnAfterValidateEvent_BET FN Agent No"(var Rec: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        CommissionLineMgrResolver.GetPurchaseLineMgr().CreateLines(RecRef);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "BETFN Commission Code", false, false)]
    local procedure "Purchase Line_OnAfterValidateEvent_BETFN Commission Code"(var Rec: Record "Purchase Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        // Sync successor -> legacy
#pragma warning disable AL0432
#pragma warning disable PC0037 // field owned by another app, keep its validation out
        Rec."BET FN Commission Code" := Rec."BETFN Commission Code";
#pragma warning restore PC0037
#pragma warning restore AL0432
        RecRef.GetTable(Rec);
        CommissionLineMgrResolver.GetPurchaseLineMgr().UpdateOnFieldChange(CopyStr(Rec.FieldCaption("BETFN Commission Code"), 1, 100), RecRef);
    end;
    #endregion
}