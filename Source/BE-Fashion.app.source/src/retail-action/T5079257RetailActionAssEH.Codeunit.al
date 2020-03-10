codeunit 5407849 T_5079257_RetailActionAss_EH
{
    // beterna FD 05.09.18  - New Object


    trigger OnRun()
    begin
    end;

    var
        RetailActionMgt_GC: Codeunit "Retail Action Mgt.";

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Item No.', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateItemNo(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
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

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Order No.', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateOrderNo(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.SetFields(Rec);
        RetailActionMgt_GC.CalcExpectedReceiptDate(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Unit Price', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateUnitPrice(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Campaign Unit Price', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateCampaignPrice(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Rounded Prices" then
            RetailActionMgt_GC.GetRoundedPrice(Rec);
        RetailActionMgt_GC.CalculateProfit(Rec);
        RetailActionMgt_GC.UpdateReduction(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Reduction', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateReduction(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Action Reduction %', false, false)]
    local procedure OnAfterValidateActionReduction(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.UpdatePrices(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Colour Code', false, false)]
    [Scope('OnPrem')]
    procedure OnAfterValidateColourCode(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        if Rec."Item No." <> '' then begin
            RetailActionMgt_GC.UpdateOrderNo(Rec);
            RetailActionMgt_GC.UpdateUnitPrice(Rec);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnAfterValidateEvent', 'Canceled', false, false)]
    local procedure OnAfterValidateCanceled(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; CurrFieldNo: Integer)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestStatusOpen_RA(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5079257, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyRetailAction(var Rec: Record "Retail Action Assigned"; var xRec: Record "Retail Action Assigned"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary() then
            exit;

        Clear(RetailActionMgt_GC);
        RetailActionMgt_GC.TestStatusOpen_RA(Rec);
    end;
}

