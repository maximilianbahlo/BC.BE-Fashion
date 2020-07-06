codeunit 5138717 "Bin Content Functions"
{
    // beterna CLI 31.07.19 - Objekt angelegt
    //                      - Code-Isolierung: FN-Funktionen aus TAB7302 "Bin Content" ausgelagert:
    //                             - ShowBinContentsForZone_FN
    //                             - SetInventoryDataOnBinContent_FN
    //                      - Kommentare aus TAB7302 "Bin Content" übernommen:
    //                             - WHS BEDAV FL 14.03.16 ShowBinContentsForZone
    //                             - BEDAV FL 05.04.16 Fkt. SetInventoryDataOnBinContent
    // beterna KWE 26.08.2019 - "OnBeforeInsert_FN", "OnBeforeDelete_FN", "OnBeforeRename_FN", "OnAfterValidateVariantCode_FN",
    //                          "OnAfterValidateZoneCode_FN", "OnBeforeCheckManualChange_FN", "OnValidateItemNoOnAfterValidateUoMCode_FN",
    //                          "OnValidateItemNoOnBeforeValidateVariantCode_FN" aus TAB7302 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure ShowBinContentsForZone_FN(LocationCode: Code[10]; ItemNo: Code[20]; VariantCode: Code[10])
    var
        Zone_LT: Record Zone;
        BinContent: Record "Bin Content";
        BinContentLookup: Page "Bin Contents List";
        ZoneFilter_L: Text;
    begin
        // beterna CLI 31.07.19 aus TAB7302 Bin Content
        // Original: WHS BEDAV FL 14.03.16...
        ZoneFilter_L := '';
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", LocationCode);
        Zone_LT.SetRange("Picking Zone", true);
        if Zone_LT.FindSet(false, false) then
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

    [Scope('OnPrem')]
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
        if BinContent_LT.FindSet(true, false) then
            repeat
                BinContent_LT.Validate("Last Phys. Inv. Date", InventoryDate_P);
                BinContent_LT.Validate("Last Phys. Inv. Time", InventoryTime_P);
                BinContent_LT.Validate("Last Phys. Inv. User", InventoryUser_P);
                BinContent_LT.Modify();
            until BinContent_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsert_FN(var BinContent_PT: Record "Bin Content"; RunTrigger_P: Boolean)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" OnInsert().
        WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(BinContent_PT,BinContent_PT.FIELDNO("Variant Code"));  // beterna THK 11.05.20

        IF RunTrigger_P THEN
            with BinContent_PT do
                "Registering Date" := WorkDate();
    end;

    [Scope('OnPrem')]
    procedure OnBeforeDelete_FN(var BinContent_PT: Record "Bin Content")
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" OnInsert().
        WHSGoodDataMgt_LC.DeleteTriggerBin(BinContent_PT, false);
    end;

    [Scope('OnPrem')]
    procedure OnBeforeRename_FN(var BinContent_PT: Record "Bin Content")
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" OnRename().
        Error(RenameNotAllowedErr);
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateVariantCode_FN(var BinContent_PT: Record "Bin Content"; var xBinContent_PT: Record "Bin Content"; CurrFieldNo_P: Integer)
    var
        WHSGoodDataMgt_LC: Codeunit "WHS Good Data Mgt.";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Variant Code - OnValidate().
        with BinContent_PT do
            WHSGoodDataMgt_LC.VerifyFashionAttributesBinContent_FN(BinContent_PT, FieldNo("Variant Code"));
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateZoneCode_FN(var BinContent_PT: Record "Bin Content"; var xBinContent_PT: Record "Bin Content"; CurrFieldNo_P: Integer)
    var
        Zone_LT: Record Zone;
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Zone Code - OnValidate().
        with BinContent_PT do
            if Zone_LT.Get("Location Code", "Zone Code") then
                Fixed := Zone_LT.Fixed;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeCheckManualChange_FN(CaptionField: Text[80]; var IsHandled: Boolean)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" CheckManualChange().
        IsHandled := true;
        exit;   //--> Rename nicht erlaubt
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterValidateUoMCode_FN(var BinContent_PT: Record "Bin Content"; Item_PT: Record Item)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Item No. - OnValidate().
        with BinContent_PT do begin
            "Item Description" := Item_PT.Description;
            "Item No. 2" := Item_PT."No. 2";
            Validate("Item Category Code", Item_PT."Item Category Code");
        end;
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnBeforeValidateVariantCode_FN(var BinContent_PT: Record "Bin Content"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7302 "Bin Content" Item No. - OnValidate().
        with BinContent_PT do
            Validate("Variant Code", '');
        IsHandled_P := true;
    end;
}

