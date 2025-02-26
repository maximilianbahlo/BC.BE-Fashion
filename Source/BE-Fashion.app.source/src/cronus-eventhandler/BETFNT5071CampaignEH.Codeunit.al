/// <summary>
/// Codeunit contains event subscribers for table 5071 "Campaign".
/// Modules: [retail-action]
/// </summary>
codeunit 5407848 "BET FN T5071CampaignEH"
{
    Access = Public;

    // SKe 31.08.2021 - #15537 added RunTrigger and IsTemporary to OnDelete-subscribers.

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterValidateEvent, "BET FN Action Reduction Pctg", false, false)]
    local procedure OnAfterValidateActionReduction_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, CopyStr(Rec.FieldCaption("BET FN Action Reduction Pctg"), 1, 30));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterValidateEvent, "BET FN Rounded Prices", false, false)]
    local procedure OnAfterValidateRoundedPrices_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, CopyStr(Rec.FieldCaption("BET FN Rounded Prices"), 1, 30));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterValidateEvent, "BET FN Action Price Type", false, false)]
    local procedure OnAfterValidateActionPriceType_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, CopyStr(Rec.FieldCaption("BET FN Action Price Type"), 1, 30));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterValidateEvent, "Starting Date", false, false)]
    local procedure OnAfterValidateStartingDate_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, CopyStr(Rec.FieldCaption("Starting Date"), 1, 30));
        RetailActionMgt_LC.UpdateCampaignLocSchedFromCampaign(Rec, CopyStr(Rec.FieldCaption("Starting Date"), 1, 30));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterValidateEvent, "Ending Date", false, false)]
    local procedure OnAfterValidateEndingDate_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, CopyStr(Rec.FieldCaption("Ending Date"), 1, 30));
        RetailActionMgt_LC.UpdateCampaignLocSchedFromCampaign(Rec, CopyStr(Rec.FieldCaption("Ending Date"), 1, 30));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnBeforeDeleteEvent, '', false, false)]
    local procedure OnBeforeDeleteCampaign_FN(var Rec: Record Campaign; RunTrigger: Boolean)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        if RunTrigger then
            // [retail-action]
            RetailActionMgt_LC.TestStatusOpen_CA(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, OnAfterDeleteEvent, '', false, false)]
    local procedure OnAfterDeleteCampaign_FN(var Rec: Record Campaign; RunTrigger: Boolean)
    var
        RetailActionMgt_LC: Codeunit "BET FN Retail Action Mgt";
    begin
        if RunTrigger and not Rec.IsTemporary() then
            // [retail-action]
            RetailActionMgt_LC.DeleteRetailActionFromCampaign(Rec);
    end;
}

