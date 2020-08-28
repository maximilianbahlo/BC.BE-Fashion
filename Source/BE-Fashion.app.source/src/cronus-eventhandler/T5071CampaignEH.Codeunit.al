/// <summary>
/// Codeunit contains event subscribers for table 5071 "Campaign".
/// Modules: [retail-action]
/// </summary>
codeunit 5407848 T_5071_Campaign_EH
{
    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterValidateEvent', 'Action Reduction %', false, false)]
    local procedure OnAfterValidateActionReduction_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, Rec.FieldCaption("Action Reduction %"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterValidateEvent', 'Rounded Prices', false, false)]
    local procedure OnAfterValidateRoundedPrices_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, Rec.FieldCaption("Rounded Prices"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterValidateEvent', 'Action Price Type', false, false)]
    local procedure OnAfterValidateActionPriceType_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, Rec.FieldCaption("Action Price Type"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterValidateEvent', 'Starting Date', false, false)]
    local procedure OnAfterValidateStartingDate_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, Rec.FieldCaption("Starting Date"));
        RetailActionMgt_LC.UpdateCampaignLocSchedFromCampaign(Rec, Rec.FieldCaption("Starting Date"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterValidateEvent', 'Ending Date', false, false)]
    local procedure OnAfterValidateEndingDate_FN(var Rec: Record Campaign; var xRec: Record Campaign; CurrFieldNo: Integer)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
        RetailActionMgt_LC.UpdateRetailActionLinesFromCampaign(Rec, Rec.FieldCaption("Ending Date"));
        RetailActionMgt_LC.UpdateCampaignLocSchedFromCampaign(Rec, Rec.FieldCaption("Ending Date"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnBeforeDeleteEvent', '', false, false)]
    local procedure OnBeforeDeleteCampaign_FN(var Rec: Record Campaign; RunTrigger: Boolean)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        if RunTrigger then
            // [retail-action]
            RetailActionMgt_LC.TestStatusOpen_CA(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnAfterDeleteEvent', '', false, false)]
    local procedure OnAfterDeleteCampaign_FN(var Rec: Record Campaign; RunTrigger: Boolean)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        if RunTrigger then
            // [retail-action]
            RetailActionMgt_LC.DeleteRetailActionFromCampaign(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::Campaign, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyCampaign_FN(var Rec: Record Campaign; var xRec: Record Campaign; RunTrigger: Boolean)
    var
        RetailActionMgt_LC: Codeunit "Retail Action Mgt.";
    begin
        // [retail-action]
        RetailActionMgt_LC.TestStatusOpen_CA(Rec);
    end;
}

