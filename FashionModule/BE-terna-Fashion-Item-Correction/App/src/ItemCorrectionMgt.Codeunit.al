namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;
using Microsoft.Inventory.Setup;
using System.Reflection;

codeunit 5594301 "Item Correction Mgt"
{
    Access = Internal;

    Permissions = tabledata "BET FN Brands Assigned" = ri,
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Item Category Vendor" = ri,
        tabledata "Field" = r,
        tabledata "Inventory Setup" = r,
        tabledata "Item" = rim,
        tabledata "Item Correction Entry" = rim;


    procedure QueryItemsToModify(ItemNoFilter: Text; var TempItem: Record Item; var TempCorrectionEntryItem: Record "Item Correction Entry"): Boolean
    var
        ItemCorrectionLQ: Query "Item Correction";
        NoDataToCorrectMsg: Label 'No data to correct.';
    begin
        Clear(ItemCorrectionLQ);
        ItemCorrectionLQ.SetFilter(ItemNo_Filter, ItemNoFilter);
        ItemCorrectionLQ.SetRange(CorrectionDone_Filter, false);
        if not ItemCorrectionLQ.Open() then
            exit(false);

        while ItemCorrectionLQ.Read() do
            FillTempTables(ItemCorrectionLQ.ItemNo, TempItem, TempCorrectionEntryItem);

        TempItem.Reset();
        if not TempItem.FindSet(false) then begin
            if GuiAllowed() then
                Message(NoDataToCorrectMsg);

            exit(false);
        end;

        exit(true);
    end;

    procedure ChangeDataPerItem(var TempItem: Record Item; var TempCorrectionEntryItem: Record "Item Correction Entry"): Boolean
    var
        Item: Record Item;
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ItemCorrectionTxt: Label 'Item Correction';

    begin
        DialogMgt.OpenQueryDialog(CopyStr(ItemCorrectionTxt, 1, 100));
        TempCorrectionEntryItem.Reset();
        repeat
            DialogMgt.UpdateQueryDialogAsDonut(100);

            if Item.Get(TempItem."No.") then begin
                TempCorrectionEntryItem.SetRange("Item No.", TempItem."No.");
                if StartCorrection(TempCorrectionEntryItem, Item) then
                    SetEntriesDone(TempCorrectionEntryItem);
            end;

            if not GoOnPossible() then begin
                DialogMgt.CloseQueryDialog();
                exit(false);
            end;
        until TempItem.Next() = 0;

        DialogMgt.CloseQueryDialog();
        exit(true);
    end;

    procedure ChangeDataPerFieldInTables(var RecordRefTarget: RecordRef; TargetFieldNo: Integer; var RecordRefItem: RecordRef; ItemFieldNo: Integer; var CorrectionEntryItem: Record "Item Correction Entry"; var Changed: Boolean)
    begin
        if FieldToChange(CorrectionEntryItem, '', ItemFieldNo) then
            if RecordRefTarget.Field(TargetFieldNo).Value() <> RecordRefItem.Field(ItemFieldNo).Value() then begin
                RecordRefTarget.Field(TargetFieldNo).Value := RecordRefItem.Field(ItemFieldNo).Value();
                Changed := true;
            end;
    end;

    procedure GoOnPossible(): Boolean
    var
        EventBridge: Codeunit "Event Bridge";
        IsHandled: Boolean;
        Result: Boolean;
    begin
        EventBridge.OnBeforeGoOnPossible(Result, IsHandled);
        if IsHandled then
            exit(Result);

        Result := GuiAllowed();
        if not Result then
            if WorkDate().DayOfWeek() = 7 then
                Result := true
            else
                Result := Time() <= 060000T;

        EventBridge.OnAfterGoOnPossible(Result);
        exit(Result);
    end;

    procedure CheckThingsToDo(FieldFilter: Text; var CorrectionEntryItem: Record "Item Correction Entry"): Boolean
    begin
        exit(FieldToChange(CorrectionEntryItem, FieldFilter, 0));
    end;

    local procedure FillTempTables(ItemNo: Code[20]; var TempItem: Record Item; var TempCorrectionEntryItem: Record "Item Correction Entry")
    var
        CorrectionEntryItem: Record "Item Correction Entry";
    begin
        TempItem.Init();
        TempItem.Validate("No.", ItemNo);
        TempItem.Insert(false);

        CorrectionEntryItem.SetCurrentKey("Item No.", "Correction Done");
        CorrectionEntryItem.SetRange("Correction Done", false);
        CorrectionEntryItem.SetRange("Item No.", TempItem."No.");
        CorrectionEntryItem.FindSet(false);
        repeat
            TempCorrectionEntryItem.Init();
            TempCorrectionEntryItem.TransferFields(CorrectionEntryItem);
            TempCorrectionEntryItem.Insert(false);
        until CorrectionEntryItem.Next() = 0;
    end;

    local procedure StartCorrection(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    begin
        EnsureMasterDataSecurityNet(Item);

        Commit(); // performance

        exit(DoCorrectionInTables(CorrectionEntryItem, Item));
    end;

    local procedure EnsureMasterDataSecurityNet(Item: Record Item)
    begin
        // Security net only: keep dependent master data available for processing.
        InsertBrandsAssigned(Item);
        InsertItemCategoryVendor(Item);
    end;

    local procedure SetEntriesDone(var CorrectionEntryItem: Record "Item Correction Entry")
    var
        CorrectionEntryItemDone: Record "Item Correction Entry";
    begin
        CorrectionEntryItem.SetRange("Change Field");
        CorrectionEntryItem.FindSet(false);
        repeat
            CorrectionEntryItemDone.ReadIsolation(IsolationLevel::UpdLock);
            if CorrectionEntryItemDone.Get(CorrectionEntryItem."Entry No.") then
                if not CorrectionEntryItemDone."Correction Done" then begin
                    CorrectionEntryItemDone.Validate("Correction Done", true);
                    CorrectionEntryItemDone.Validate("Correction Done From User", CopyStr(UserId(), 1, MaxStrLen(CorrectionEntryItemDone."Correction Done From User")));
                    CorrectionEntryItemDone.Validate("Correction Done Date", Today());
                    CorrectionEntryItemDone.Validate("Correction Done Time", Time());
                    CorrectionEntryItemDone.Modify(false);
                end;
        until CorrectionEntryItem.Next() = 0;
    end;

    local procedure DoCorrectionInTables(var CorrectionEntryItem: Record "Item Correction Entry"; Item: Record Item): Boolean
    var
        ItemCorrection: Enum "Item Correction";
        ItemCorrectionDocument: Interface "Item Correction Document";
        i: Integer;

    begin
        foreach i in Enum::"Item Correction".Ordinals() do begin
            ItemCorrection := Enum::"Item Correction".FromInteger(i);
            SetCorrectionType(CorrectionEntryItem, ItemCorrection);
            ItemCorrectionDocument := ItemCorrection;
            if not ItemCorrectionDocument.ModifyData(CorrectionEntryItem, Item) then
                exit(false);
        end;
        exit(true);
    end;

    local procedure SetCorrectionType(var CorrectionEntryItem: Record "Item Correction Entry"; CorrectionType: Enum "Item Correction")
    var
        TempCorrectionEntryToUpdate: Record "Item Correction Entry" temporary;
    begin
        TempCorrectionEntryToUpdate.Copy(CorrectionEntryItem, true);
        if not TempCorrectionEntryToUpdate.FindSet(false) then
            exit;

        repeat
            if TempCorrectionEntryToUpdate."Correction Type" = CorrectionType then
                continue;

            TempCorrectionEntryToUpdate."Correction Type" := CorrectionType;
            TempCorrectionEntryToUpdate.Modify(false);
        until TempCorrectionEntryToUpdate.Next() = 0;
    end;

    local procedure InsertBrandsAssigned(Item: Record Item)
    var
        BrandsAssigned: Record "BET FN Brands Assigned";
    begin
        if (Item."Vendor No." = '') or
           (Item."BET FN Brand" = '')
        then
            exit;

        if not IsBrandAssignmentEnabled() then
            exit;

        BrandsAssigned.SetRange("Vendor No.", Item."Vendor No.");
        BrandsAssigned.SetRange("Brand Code", Item."BET FN Brand");
        if not BrandsAssigned.IsEmpty() then
            exit;

        BrandsAssigned.Init();
        BrandsAssigned.Validate("Vendor No.", Item."Vendor No.");
        BrandsAssigned.Validate("Brand Code", Item."BET FN Brand");
        BrandsAssigned.Insert(false);
    end;

    local procedure IsBrandAssignmentEnabled(): Boolean
    var
        FashionSetup: Record "BET FN Fashion Setup";
        InventorySetup: Record "Inventory Setup";
    begin
        FashionSetup.SetLoadFields("Brands used");
        if not FashionSetup.Get() then
            exit(false);

        if FashionSetup."Brands used" then
            exit(true);

        InventorySetup.SetLoadFields("BET FN Use Of Master Data");
        if not InventorySetup.Get() then
            exit(false);

        exit(InventorySetup."BET FN Use Of Master Data" = InventorySetup."BET FN Use Of Master Data"::"Extended Master Data");
    end;

    local procedure InsertItemCategoryVendor(Item: Record Item)
    var
        ItemCategoryVendor: Record "BET FN Item Category Vendor";
    begin
        if (Item."Item Category Code" = '') or
           (Item."Vendor No." = '')
        then
            exit;

        ItemCategoryVendor.SetRange("Item Category Code", Item."Item Category Code");
        ItemCategoryVendor.SetRange("Vendor No.", Item."Vendor No.");
        if not ItemCategoryVendor.IsEmpty() then
            exit;

        ItemCategoryVendor.Init();
        ItemCategoryVendor.Validate("Item Category Code", Item."Item Category Code");
        ItemCategoryVendor.Validate("Vendor No.", Item."Vendor No.");
        ItemCategoryVendor.Insert(false);
    end;

    local procedure FieldToChange(var CorrectionEntryItem: Record "Item Correction Entry"; FieldFilter: Text; FieldNo: Integer): Boolean
    begin
        if FieldNo <> 0 then
            CorrectionEntryItem.SetRange("Change Field", FieldNo)
        else
            CorrectionEntryItem.SetFilter("Change Field", FieldFilter);

        exit(not CorrectionEntryItem.IsEmpty());
    end;
}
