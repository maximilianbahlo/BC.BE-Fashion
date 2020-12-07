/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
codeunit 5407849 "BET FN T5079257RtlActAssgdEH"
{
    // beterna FD 05.09.18  - New Object


    trigger OnRun()
    begin
    end;

    var
        RetailActionMgt_GC: Codeunit "BET FN Retail Action Mgt";

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateItemNo(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Order No.', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateOrderNo(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.SetFields(Rec);
        RetailActionMgt_GC.CalcExpectedReceiptDate(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Unit Price', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateUnitPrice(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Campaign Unit Price', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateCampaignPrice(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Rounded Prices" then
            RetailActionMgt_GC.GetRoundedPrice(Rec);
        RetailActionMgt_GC.CalculateProfit(Rec);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Reduction', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateReduction(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Action Reduction %', false, false)]
    local procedure OnAfterValidateActionReduction(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Colour Code', false, false)]
    [Scope('OnPrem')]
    local procedure OnAfterValidateColourCode(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Item No." <> '' then begin
            RetailActionMgt_GC.UpdateOrderNo(Rec);
            RetailActionMgt_GC.UpdateUnitPrice(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnAfterValidateEvent', 'Canceled', false, false)]
    local procedure OnAfterValidateCanceled(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestStatusOpen_RA(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"BET FN Retail Action Assigned", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyRetailAction(var Rec: Record "BET FN Retail Action Assigned"; var xRec: Record "BET FN Retail Action Assigned"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestStatusOpen_RA(Rec);
    end;
}

