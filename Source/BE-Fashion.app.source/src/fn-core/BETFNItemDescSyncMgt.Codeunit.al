/// <summary>
/// [item-desc-sync] Sync item description to item variant description.
/// </summary>
codeunit 5079268 "BET FN Item Desc Sync Mgt"
{

    var
        ResetFlagQst: Label 'Do you want to reset the manual description flag for %1 item variants?', Comment = '%2: No. of item variants"';
        CopyDescQst: Label 'Do you want to copy the item description to %1 item variants?', Comment = '%2: No. of item variants"';

    #region trigger

    procedure CopyDescriptionToItemVariant(Item: Record Item; xItem: Record Item; CurrFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        if (Item.Description <> xItem.Description) then begin
            ItemVariant.SetCurrentKey("Item Id", "Code");
            ItemVariant.SetRange("Item Id", Item.SystemId);
            ItemVariant.SetRange("BET FN Manual Description", false);
            if ItemVariant.FindSet(true, false) then begin
                repeat
                    ItemVariant.Validate(Description, Item.Description);
                    ItemVariant.Modify();
                until ItemVariant.Next() = 0;
            end;
        end;
    end;

    procedure CopyDescription2ToItemVariant(Item: Record Item; xItem: Record Item; CurrFieldNo: Integer)
    var
        ItemVariant: Record "Item Variant";
    begin
        if (Item."Description 2" <> xItem."Description 2") then begin
            ItemVariant.SetCurrentKey("Item Id", "Code");
            ItemVariant.SetRange("Item Id", Item.SystemId);
            ItemVariant.SetRange("BET FN Manual Description 2", false);
            if ItemVariant.FindSet(true, false) then begin
                repeat
                    ItemVariant.Validate("Description 2", Item."Description 2");
                    ItemVariant.Modify();
                until ItemVariant.Next() = 0;
            end;
        end;
    end;

    #endregion trigger

    #region page

    procedure SetManualDescriptionFlag(var ItemVariant: Record "Item Variant"; xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if (ItemVariant.Description <> xItemVariant.Description) and (CurrFieldNo = ItemVariant.FieldNo(Description)) then begin
            ItemVariant."BET FN Manual Description" := true;
        end;
    end;

    procedure SetManualDescription2Flag(var ItemVariant: Record "Item Variant"; xItemVariant: Record "Item Variant"; CurrFieldNo: Integer)
    begin
        if (ItemVariant."Description 2" <> xItemVariant."Description 2") and (CurrFieldNo = ItemVariant.FieldNo("Description 2")) then begin
            ItemVariant."BET FN Manual Description 2" := true;
        end;
    end;

    procedure ResetManualDescription(var ItemVariant: Record "Item Variant")
    begin
        ItemVariant.SetRange("BET FN Manual Description", true);
        if not ItemVariant.IsEmpty() then begin

            if not Confirm(ResetFlagQst, false, ItemVariant.Count()) then
                exit;

            ItemVariant.LockTable();
            ItemVariant.ModifyAll("BET FN Manual Description", false);
        end;
    end;

    procedure ResetManualDescription2(var ItemVariant: Record "Item Variant")
    begin
        ItemVariant.SetRange("BET FN Manual Description 2", true);
        if not ItemVariant.IsEmpty() then begin

            if not Confirm(ResetFlagQst, false, ItemVariant.Count()) then
                exit;

            ItemVariant.LockTable();
            ItemVariant.ModifyAll("BET FN Manual Description 2", false);
        end;
    end;

    procedure CopyItemDescriptionsToItemVariant(var ItemVariant: Record "Item Variant"; DescriptionFieldID: Integer)
    var
        Item: Record Item;
        BETFNDialogMgt: Codeunit "BET FN Dialog Mgt";
    begin
        if not Confirm(CopyDescQst, false, ItemVariant.Count) then
            exit;

        ItemVariant.SetCurrentKey("Item No.", "Code");
        if ItemVariant.FindSet(true, false) then begin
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