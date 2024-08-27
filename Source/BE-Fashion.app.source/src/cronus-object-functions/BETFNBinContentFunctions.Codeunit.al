/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138717 "BET FN Bin Content Functions"
{


    /// <summary>
    /// ShowBinContentsForZone_FN.
    /// </summary>
    /// <param name="LocationCode">Code[10].</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="VariantCode">Code[10].</param>
    procedure ShowBinContentsForZone_FN(LocationCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10])
    var
        BinContent: Record "Bin Content";
        Zone_LT: Record Zone;
        BinContentLookup: Page "Bin Contents List";
        ZoneFilter_L: Text;
    begin
        // beterna CLI 31.07.19 aus TAB7302 Bin Content
        // Original: WHS BEDAV FL 14.03.16...
        ZoneFilter_L := '';
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", LocationCode);
        Zone_LT.SetRange("BET FN Picking Zone", true);
        if Zone_LT.FindSet(false) then
            repeat
                ZoneFilter_L := ZoneFilter_L + Zone_LT.Code + '|'

            until Zone_LT.Next() = 0;
        if StrLen(ZoneFilter_L) > 0 then
            ZoneFilter_L := CopyStr(ZoneFilter_L, 1, StrLen(ZoneFilter_L) - 1);



        BinContent.Reset();
        BinContent.SetCurrentKey("Location Code", "Item No.", "Variant Code");
        BinContent.SetRange("Item No.", ItemNo);
        BinContent.SetRange("Variant Code", VariantCode);
        BinContent.SetFilter("Zone Code", ZoneFilter_L);
        BinContentLookup.SetTableView(BinContent);
        BinContentLookup.Initialize(LocationCode);
        BinContentLookup.RunModal();
        Clear(BinContentLookup);
    end;

    /// <summary>
    /// SetInventoryDataOnBinContent_FN.
    /// </summary>
    /// <param name="LocationCode_P">Code[10].</param>
    /// <param name="BinCode_P">Code[20].</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="VariantCode_P">Code[10].</param>
    /// <param name="InventoryDate_P">Date.</param>
    /// <param name="InventoryTime_P">Time.</param>
    /// <param name="InventoryUser_P">Text[30].</param>
    procedure SetInventoryDataOnBinContent_FN(LocationCode_P: Code[10]; BinCode_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; InventoryDate_P: Date; InventoryTime_P: Time; InventoryUser_P: Text[30])
    var
        BinContent_LT: Record "Bin Content";
    begin
        // beterna CLI 31.07.19 aus TAB7302 Bin Content
        // Original: BEDAV FL 05.04.16...
        BinContent_LT.Reset();
        BinContent_LT.SetRange("Location Code", LocationCode_P);
        BinContent_LT.SetRange("Bin Code", BinCode_P);
        BinContent_LT.SetRange("Item No.", ItemNo_P);
        BinContent_LT.SetRange("Variant Code", VariantCode_P);
        if BinContent_LT.FindSet(true) then
            repeat
                BinContent_LT.Validate("BET FN Last Physical Invt Date", InventoryDate_P);
                BinContent_LT.Validate("BET FN Last Physical Invt Time", InventoryTime_P);
                BinContent_LT.Validate("BET FN Last Physical Invt User", InventoryUser_P);
                BinContent_LT.Modify();
            until BinContent_LT.Next() = 0;
    end;

    /// <summary>
    /// SetRegisteringDate.
    /// </summary>
    /// <param name="BinContent_PT">VAR Record "Bin Content".</param>
    /// <param name="RunTrigger_P">Boolean.</param>
    procedure SetRegisteringDate(var BinContent_PT: Record "Bin Content"; RunTrigger_P: Boolean)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" OnInsert().    
        if RunTrigger_P then
            BinContent_PT."BET FN Registering Date" := WorkDate();
    end;

    /// <summary>
    /// ForbidRename.
    /// </summary>
    /// <param name="BinContent_PT">VAR Record "Bin Content".</param>
    procedure ForbidRename(var BinContent_PT: Record "Bin Content")
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" OnRename().
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// SetBinCodeFixed.
    /// </summary>
    /// <param name="BinContent_PT">VAR Record "Bin Content".</param>
    procedure SetBinCodeFixed(var BinContent_PT: Record "Bin Content")
    var
        Zone_LT: Record Zone;
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Zone Code - OnValidate().
        if Zone_LT.Get(BinContent_PT."Location Code", BinContent_PT."Zone Code") then
            BinContent_PT.Fixed := Zone_LT."BET FN Fixed";
    end;

    /// <summary>
    /// OnBeforeCheckManualChange_FN.
    /// </summary>
    /// <param name="CaptionField">Text[80].</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure OnBeforeCheckManualChange_FN(CaptionField: Text[80]; var IsHandled: Boolean)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" CheckManualChange().
        IsHandled := true;
        exit;   //--> Rename nicht erlaubt
    end;

    /// <summary>
    /// FillFNFieldsOnBinContentFromItem.
    /// </summary>
    /// <param name="BinContent_PT">VAR Record "Bin Content".</param>
    /// <param name="Item_PT">Record Item.</param>
    procedure FillFNFieldsOnBinContentFromItem(var BinContent_PT: Record "Bin Content"; Item_PT: Record Item)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Item No. - OnValidate().
        BinContent_PT."BET FN Item Description" := Item_PT.Description;
        BinContent_PT."BET FN Item No 2" := Item_PT."No. 2";
        BinContent_PT.Validate(BinContent_PT."BET FN Item Category Code", Item_PT."Item Category Code");
    end;

    /// <summary>
    /// ValidateVariantCode.
    /// </summary>
    /// <param name="BinContent_PT">VAR Record "Bin Content".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure ValidateVariantCode(var BinContent_PT: Record "Bin Content"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Item No. - OnValidate().
        BinContent_PT.Validate(BinContent_PT."Variant Code", '');
        IsHandled_P := true;
    end;
}

