/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
codeunit 5407849 "BET FN T5079257RtlActAssgdEH"
{
    Access = Public;

    var
        RetailActionMgt_GC: Codeunit "BET FN Retail Action Mgt";

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Item No.", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_ItemNo(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestItemInAnotherAction(Rec);
        RetailActionMgt_GC.SetFields(Rec);
        RetailActionMgt_GC.UpdateOrderNo(Rec);
        RetailActionMgt_GC.UpdateUnitPrice(Rec);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Order No.", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_OrderNo(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.SetFields(Rec);
        RetailActionMgt_GC.CalcExpectedReceiptDate(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Unit Price", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_UnitPrice(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Campaign Unit Price", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_CampaignUnitPrice(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Rounded Prices" then
            RetailActionMgt_GC.GetRoundedPrice(Rec);
        RetailActionMgt_GC.CalculateProfit(Rec);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, Reduction, false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_Reduction(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Action Reduction %", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_ActionReduction(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, "Colour Code", false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_ColourCode(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Item No." <> '' then begin
            RetailActionMgt_GC.UpdateOrderNo(Rec);
            RetailActionMgt_GC.UpdateUnitPrice(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", OnAfterValidateEvent, Canceled, false, false)]
    local procedure BETFNRetailActionAssigned_OnAfterValidateEvent_Canceled(var Rec: Record "BET FN Retail Action Assigned")
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestStatusOpen_RA(Rec);
    end;
}

