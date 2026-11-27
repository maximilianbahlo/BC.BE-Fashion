namespace BeTerna.Fashion.Commission.Document;

using Microsoft.Sales.Document;
using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;

codeunit 5595113 CommSalesLineSubscriber
{
    Access = Public;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInsertEvent, '', false, false)]
    local procedure "Sales Line_OnAfterInsertEvent"(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if not Rec.IsTemporary() then
            if RunTrigger then begin
                // [commission] Create sales commission lines for sales line.
                RecRef.GetTable(Rec);
                CommissionLineMgrResolver.GetSalesLineMgr().CreateLines(RecRef);
            end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterDeleteEvent, '', false, false)]
    local procedure "Sales Line_OnAfterDeleteEvent"(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            // [commission] Delete sales commission lines for sales line.
            RecRef.GetTable(Rec);
            CommissionLineMgrResolver.GetSalesLineMgr().DeleteForLine(RecRef);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterModifyEvent, '', false, false)]
    local procedure "Sales Line_OnAfterModifyEvent"(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        if RunTrigger and not Rec.IsTemporary() then begin
            RecRef.GetTable(Rec);
            CommissionLineMgrResolver.GetSalesLineMgr().CreateLinesFromModify(RecRef, RunTrigger);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "BET FN Agent No", false, false)]
    local procedure "Sales Line_OnAfterValidateEvent_BET FN Agent No"(var Rec: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        CommissionLineMgrResolver.GetSalesLineMgr().UpdateOnFieldChange(CopyStr(Rec.FieldName("BET FN Agent No"), 1, 100), RecRef);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "BETFN Commission Code", false, false)]
    local procedure "Sales Line_OnAfterValidateEvent_BETFN Commission Code"(var Rec: Record "Sales Line")
    var
        CommissionLineMgrResolver: Codeunit CommissionLineMgrResolver;
        RecRef: RecordRef;
    begin
        RecRef.GetTable(Rec);
        CommissionLineMgrResolver.GetSalesLineMgr().UpdateOnFieldChange(CopyStr(Rec.FieldName("BETFN Commission Code"), 1, 100), RecRef);
    end;


#pragma warning disable AL0432
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "BET FN Commission Code", false, false)]
    local procedure "Sales Line_OnAfterValidateEvent_BET FN Commission Code"(var Rec: Record "Sales Line")
    begin
        Rec.Validate("BETFN Commission Code", Rec."BET FN Commission Code");
    end;
#pragma warning restore AL0432
}