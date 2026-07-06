namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Foundation.NoSeries;
using Microsoft.Inventory.Item;
using System.Reflection;
using System.Utilities;

codeunit 5594300 "Item Correction Facade"
{
    Access = Public;
    Permissions = tabledata Item = rm, tabledata "Item Correction Entry" = i, tabledata "BET FN Fashion Setup" = r;
    trigger OnRun()
    begin
        StartItemCorrection('', false);
    end;

    /// <summary>
    /// This procedure is used to start the item correction process. It takes an optional filter for item numbers and a boolean to determine if the user should be prompted before starting the correction.
    /// </summary>
    /// <param name="ItemNoFilter">Optional filter for item numbers.</param>
    /// <param name="AskQuestion">Boolean to determine if the user should be prompted before starting the correction.</param>
    procedure StartItemCorrection(ItemNoFilter: Text; AskQuestion: Boolean)
    var
        TempItem: Record Item temporary;
        TempCorrectionEntryItem: Record "Item Correction Entry" temporary;
        ItemCorrectionMgt: Codeunit "Item Correction Mgt";
        IsHandled: Boolean;
    begin
        OnBeforeStartItemCorrection(ItemNoFilter, AskQuestion, IsHandled);
        if IsHandled then
            exit;

        if not IsItemCorrectionActive(AskQuestion) then
            exit;

        if not ConfirmStartItemCorrection(AskQuestion) then
            exit;

        if not ItemCorrectionMgt.QueryItemsToModify(ItemNoFilter, TempItem, TempCorrectionEntryItem) then
            exit;


        if not ItemCorrectionMgt.ChangeDataPerItem(TempItem, TempCorrectionEntryItem) then
            exit;

        ShowItemCorrectionSuccessMessage(AskQuestion);

        OnAfterStartItemCorrection(ItemNoFilter, AskQuestion);
    end;

    /// <summary>
    /// This procedure creates an entry line in the "Item Correction Entry" table for a specific item, field, and its old and new values.
    /// </summary>
    /// <param name="Item">The item record for which the correction entry line is being created.</param>
    /// <param name="FieldNo">The field number of the item that is being corrected.</param>
    /// <param name="OldValue">The old value of the field before correction.</param>
    /// <param name="NewValue">The new value of the field after correction.</param>
    procedure CreateEntryLine(var Item: Record Item; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    var
        FieldTab: Record "Field";
        ItemCorrectionEntry: Record "Item Correction Entry";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        EntryNo: Integer;
        IsHandled: Boolean;
        UpdateTxt: Label 'Update %1', Comment = '%1=Field Caption';
    begin
        OnBeforeCreateItemEntryLine(Item, FieldNo, OldValue, NewValue, IsHandled);
        if IsHandled then
            exit;

        if not IsItemCorrectionActive(false) then
            exit;

        EntryNo := SequenceNoMgt.GetNextSeqNo(Database::"Item Correction Entry");

        ItemCorrectionEntry.Init();
        ItemCorrectionEntry.Validate("Entry No.", EntryNo);
        ItemCorrectionEntry.Validate("Item No.", Item."No.");
        ItemCorrectionEntry.Validate("Change Field", FieldNo);
        ItemCorrectionEntry.Validate("Old Value", OldValue);
        ItemCorrectionEntry.Validate("New Value", NewValue);

        FieldTab.Reset();
        FieldTab.SetLoadFields("Field Caption");
        if FieldTab.Get(Database::Item, FieldNo) then
            ItemCorrectionEntry.Validate(Description, StrSubstNo(UpdateTxt, FieldTab."Field Caption"));

        ItemCorrectionEntry.Insert(true);

        OnAfterCreateItemEntryLine(Item, ItemCorrectionEntry, FieldNo, OldValue, NewValue);
    end;

    /// <summary>
    /// This procedure creates an entry line in the "Item Correction Entry" table for a specific item variant, field, and its old and new values.
    /// </summary>
    /// <param name="ItemVariant">The item variant record for which the correction entry line is being created.</param>
    /// <param name="FieldNo">The field number of the item variant that is being corrected.</param>
    /// <param name="OldValue">The old value of the field before correction.</param>
    /// <param name="NewValue">The new value of the field after correction.</param>
    procedure CreateEntryLine(var ItemVariant: Record "Item Variant"; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    var
        ItemCorrectionEntry: Record "Item Correction Entry";
        FieldTab: Record "Field";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        EntryNo: Integer;
        IsHandled: Boolean;
        UpdateLbl: Label 'Update %1', Comment = '%1=Field Caption';
    begin
        OnBeforeCreateItemVariantEntryLine(ItemVariant, FieldNo, OldValue, NewValue, IsHandled);
        if IsHandled then
            exit;

        if not IsItemCorrectionActive(false) then
            exit;

        EntryNo := SequenceNoMgt.GetNextSeqNo(Database::"Item Correction Entry");

        ItemCorrectionEntry.Init();
        ItemCorrectionEntry.Validate("Entry No.", EntryNo);
        ItemCorrectionEntry.Validate("Item No.", ItemVariant."Item No.");
        ItemCorrectionEntry.Validate("Variant Code", ItemVariant.Code);
        ItemCorrectionEntry.Validate("Change Field", FieldNo);
        ItemCorrectionEntry.Validate("Old Value", OldValue);
        ItemCorrectionEntry.Validate("New Value", NewValue);

        FieldTab.SetLoadFields("Field Caption");
        if FieldTab.Get(Database::"Item Variant", FieldNo) then
            ItemCorrectionEntry.Validate(Description, StrSubstNo(UpdateLbl, FieldTab."Field Caption"));

        ItemCorrectionEntry.Insert(true);

        OnAfterCreateItemVariantEntryLine(ItemVariant, ItemCorrectionEntry, FieldNo, OldValue, NewValue);
    end;

    /// <summary>
    /// This procedure checks whether item correction is active in Fashion Setup.
    /// </summary>
    /// <param name="ThrowError">Boolean to determine if an actionable error should be shown when item correction is inactive.</param>
    /// <returns>True if item correction is active; otherwise false.</returns>
    procedure IsItemCorrectionActive(ThrowError: Boolean): Boolean
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ErrorInfo: ErrorInfo;
        HasFashionSetup: Boolean;
        ItemCorrectionInactiveLbl: Label 'Item Correction is not active.', Comment = 'Shown when item correction is disabled in Fashion Setup.';
        ActivateItemCorrectionErr: Label 'Activate the Use Item Correction field in Fashion Setup before using Item Correction.', Comment = 'Shown when item correction is disabled in Fashion Setup.';
        OpenFashionSetupLbl: Label 'Open Fashion Setup', Comment = 'Navigation action caption to open the Fashion Setup page.';
    begin
        BETFNFashionSetup.SetLoadFields("Use Item Correction");
        HasFashionSetup := BETFNFashionSetup.Get();
        if HasFashionSetup and BETFNFashionSetup."Use Item Correction" then
            exit(true);

        if ThrowError then begin
            ErrorInfo.Title := ItemCorrectionInactiveLbl;
            ErrorInfo.Message := ActivateItemCorrectionErr;
            ErrorInfo.PageNo(Page::"BET FN Fashion Setup");
            ErrorInfo.FieldNo(BETFNFashionSetup.FieldNo("Use Item Correction"));
            if HasFashionSetup then
                ErrorInfo.RecordId(BETFNFashionSetup.RecordId());
            ErrorInfo.AddNavigationAction(OpenFashionSetupLbl);
            Error(ErrorInfo);
        end;

        exit(false);
    end;

    local procedure ConfirmStartItemCorrection(AskQuestion: Boolean): Boolean
    var
        ConfirmManagement: Codeunit "Confirm Management";
        StartCorrectionQst: Label 'Start Item Correction. Continue?', Comment = 'Confirmation shown before starting item correction.';
    begin
        if not AskQuestion then
            exit(true);

        exit(ConfirmManagement.GetResponse(StartCorrectionQst, false));
    end;

    local procedure ShowItemCorrectionSuccessMessage(AskQuestion: Boolean)
    var
        ItemCorrectionSuccessMsg: Label 'Item Correction successful', Comment = 'Shown after item correction finished successfully.';
    begin
        if AskQuestion and GuiAllowed() then
            Message(ItemCorrectionSuccessMsg);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartItemCorrection(var ItemNoFilter: Text; var AskQuestion: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterStartItemCorrection(ItemNoFilter: Text; AskQuestion: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemEntryLine(var Item: Record Item; var FieldNo: Integer; var OldValue: Code[100]; var NewValue: Code[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemEntryLine(var Item: Record Item; var ItemCorrectionEntry: Record "Item Correction Entry"; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateItemVariantEntryLine(var ItemVariant: Record "Item Variant"; var FieldNo: Integer; var OldValue: Code[100]; var NewValue: Code[100]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateItemVariantEntryLine(var ItemVariant: Record "Item Variant"; var ItemCorrectionEntry: Record "Item Correction Entry"; FieldNo: Integer; OldValue: Code[100]; NewValue: Code[100])
    begin
    end;
}
