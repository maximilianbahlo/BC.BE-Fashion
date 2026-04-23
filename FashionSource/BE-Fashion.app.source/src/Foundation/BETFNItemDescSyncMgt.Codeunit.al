/// <summary>
/// [item-desc-sync] Sync item description to item variant description.
/// </summary>
codeunit 5079270 "BET FN Item Desc Sync Mgt"
{
    Access = Public;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Variant" = rm;

    var
        CopyDescQst: Label 'Do you want to copy the item description to %1 item variants?', Comment = '%2: No. of item variants"';
        ResetFlagQst: Label 'Do you want to reset the manual description flag for %1 item variants?', Comment = '%2: No. of item variants"';

    #region trigger

    procedure CopyDescriptionToItemVariant(Item: Record Item; xItem: Record Item; CurrFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        if (Item.Description <> xItem.Description) and (not IsNullGuid(Item.SystemId)) then begin
            ItemVariant.SetCurrentKey("Item Id", "Code");
            ItemVariant.SetRange("Item Id", Item.SystemId);
            ItemVariant.SetRange("BET FN Manual Description", false);
            if ItemVariant.FindSet(true) then
                repeat
                    ItemVariant.Validate(Description, Item.Description);
                    ItemVariant.Modify();
                until ItemVariant.Next() = 0;
        end;
    end;

    /// <summary>
    /// CopyDescription2ToItemVariant.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    /// <param name="xItem">Record Item.</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure CopyDescription2ToItemVariant(Item: Record Item; xItem: Record Item; CurrFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        if (Item."Description 2" <> xItem."Description 2") and (not IsNullGuid(Item.SystemId)) then begin
            ItemVariant.SetCurrentKey("Item Id", "Code");
            ItemVariant.SetRange("Item Id", Item.SystemId);
            ItemVariant.SetRange("BET FN Manual Description 2", false);
            if ItemVariant.FindSet(true) then
                repeat
                    ItemVariant.Validate("Description 2", Item."Description 2");
                    ItemVariant.Modify();
                until ItemVariant.Next() = 0;
        end;
    end;

    #endregion trigger

    #region page

    /// <summary>
    /// SetManualDescriptionFlag.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="xItemVariant">Record "Item Variant".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure SetManualDescriptionFlag(var ItemVariant: Record "Item Variant"; xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if (ItemVariant.Description <> xItemVariant.Description) and (CurrFieldNo = ItemVariant.FieldNo(Description)) then
            ItemVariant."BET FN Manual Description" := true;
    end;

    /// <summary>
    /// SetManualDescription2Flag.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="xItemVariant">Record "Item Variant".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure SetManualDescription2Flag(var ItemVariant: Record "Item Variant"; xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if (ItemVariant."Description 2" <> xItemVariant."Description 2") and (CurrFieldNo = ItemVariant.FieldNo("Description 2")) then
            ItemVariant."BET FN Manual Description 2" := true;
    end;

    /// <summary>
    /// ResetManualDescription.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    procedure ResetManualDescription(var ItemVariant: Record "Item Variant")
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ItemVariant.SetRange("BET FN Manual Description", true);
        if not ItemVariant.IsEmpty() then begin

            if not ConfirmManagement.GetResponse(StrSubstNo(ResetFlagQst, ItemVariant.Count()), false) then
                exit;

            ItemVariant.ModifyAll("BET FN Manual Description", false);
        end;
    end;

    /// <summary>
    /// ResetManualDescription2.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    procedure ResetManualDescription2(var ItemVariant: Record "Item Variant")
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        ItemVariant.SetRange("BET FN Manual Description 2", true);
        if not ItemVariant.IsEmpty() then begin

            if not ConfirmManagement.GetResponse(StrSubstNo(ResetFlagQst, ItemVariant.Count()), false) then
                exit;

            ItemVariant.ModifyAll("BET FN Manual Description 2", false);
        end;
    end;

    /// <summary>
    /// CopyItemDescriptionsToItemVariant.
    /// </summary>
    /// <param name="ItemVariant">VAR Record "Item Variant".</param>
    /// <param name="DescriptionFieldID">Integer.</param>
    procedure CopyItemDescriptionsToItemVariant(var ItemVariant: Record "Item Variant"; DescriptionFieldID: Integer)
    var
        Item: Record Item;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(CopyDescQst, ItemVariant.Count()), false) then
            exit;

        ItemVariant.SetCurrentKey("Item No.", "Code");
        if ItemVariant.FindSet(true) then begin
            BETFNDialogMgt.OpenDialog(ItemVariant.Count(), '');
            repeat
                if Item."No." <> ItemVariant."Item No." then
                    Item.Get(ItemVariant."Item No.");

                case DescriptionFieldID of
                    ItemVariant.FieldNo(Description):
                        if ItemVariant.Description <> Item.Description then begin
                            ItemVariant.Description := Item.Description;
                            ItemVariant.Modify();
                        end;

                    ItemVariant.FieldNo("Description 2"):
                        ItemVariant."Description 2" := Item."Description 2";
                end;

                BETFNDialogMgt.UpdateDialog(0);
            until ItemVariant.Next() = 0;
            BETFNDialogMgt.CloseDialog();
        end;
    end;

    #endregion page
}