/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079412 "BET FN Warehouse Jnl Ln Funcs"
{


    /// <summary>
    /// InsertFashionAttributes_FN.
    /// </summary>
    /// <param name="WhseJnlLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="WarehouseActivityLine_PT">Record "Warehouse Activity Line".</param>
    procedure InsertFashionAttributes_FN(var WhseJnlLine_PT: Record "Warehouse Journal Line"; WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
    begin
        // beterna CLI 24.02.19
        // Fashion WHS
        WhseJnlLine_PT."BET FN Item No 2" := WarehouseActivityLine_PT."BET FN Item No 2";
        WhseJnlLine_PT.Description := WarehouseActivityLine_PT.Description;
        WhseJnlLine_PT."BET FN Size Run" := WarehouseActivityLine_PT."BET FN Size Run";
        WhseJnlLine_PT."BET FN Size" := WarehouseActivityLine_PT."BET FN Size";
        WhseJnlLine_PT."BET FN Colour" := WarehouseActivityLine_PT."BET FN Colour";
        if Item_LT.Get(WhseJnlLine_PT."Item No.") then begin
            WhseJnlLine_PT."BET FN Item Category Code" := Item_LT."Item Category Code";
#pragma warning disable AL0432
            WhseJnlLine_PT."BET FN Vendor Item No" := CopyStr(Item_LT."Vendor Item No.", 1, MaxStrLen(WhseJnlLine_PT."BET FN Vendor Item No"));
#pragma warning restore AL0432
            WhseJnlLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
        end;
    end;

    /// <summary>
    /// InsertFNFieldsFromItemJnlLine.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="ItemJnlLine_PT">Record "Item Journal Line".</param>
    procedure InsertFNFieldsFromItemJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; ItemJnlLine_PT: Record "Item Journal Line")
    begin
        // beterna CLI 20.03.19
        // Fashion WHS
        WarehouseJournalLine_PT."BET FN EAN" := ItemJnlLine_PT."BET FN EAN Code";
#pragma warning disable AL0432
        WarehouseJournalLine_PT."BET FN Vendor Item No" := ItemJnlLine_PT."BET FN Vendor Item No";
#pragma warning restore AL0432
        WarehouseJournalLine_PT."BET FN Vendor Item No 50" := ItemJnlLine_PT."BET FN Vendor Item No 50";
        WarehouseJournalLine_PT."BET FN Size Run" := ItemJnlLine_PT."BET FN Size Run";
        WarehouseJournalLine_PT."BET FN Size" := ItemJnlLine_PT."BET FN Size";
        WarehouseJournalLine_PT."BET FN Colour" := ItemJnlLine_PT."BET FN Colour";
        WarehouseJournalLine_PT."BET FN Item Category Code" := ItemJnlLine_PT."Item Category Code";
        WarehouseJournalLine_PT."BET FN Item No 2" := ItemJnlLine_PT."BET FN Item No 2";
        WarehouseJournalLine_PT.Description := ItemJnlLine_PT.Description;

    end;

    /// <summary>
    /// OnBeforeWhseJnlRegisterLine_FN.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="WarehouseActivityLine_PT">Record "Warehouse Activity Line".</param>
    procedure OnBeforeWhseJnlRegisterLine_FN(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
    begin
        // beterna CLI 26.04.19
        // Fashion WHS
        Item_LT.Get(WarehouseJournalLine_PT."Item No.");
        WarehouseJournalLine_PT."BET FN Item No 2" := WarehouseActivityLine_PT."BET FN Item No 2";
        WarehouseJournalLine_PT.Description := WarehouseActivityLine_PT.Description;
#pragma warning disable AL0432
        WarehouseJournalLine_PT."BET FN Vendor Item No" := CopyStr(Item_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
        WarehouseJournalLine_PT."BET FN Vendor Item No 50" := Item_LT."Vendor Item No.";
        WarehouseJournalLine_PT."BET FN Size Run" := WarehouseActivityLine_PT."BET FN Size Run";
        WarehouseJournalLine_PT."BET FN Size" := WarehouseActivityLine_PT."BET FN Size";
        WarehouseJournalLine_PT."BET FN Colour" := WarehouseActivityLine_PT."BET FN Colour";
        WarehouseJournalLine_PT."BET FN Item Category Code" := Item_LT."Item Category Code";
    end;

    /// <summary>
    /// VerifyFashionAttributes_FN.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="CalledByFieldNo_P">Integer.</param>
    procedure VerifyFashionAttributes_FN(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        // beterna CLI 31.07.19 aus TAB7311 Warehouse Journal Line
        // Fashion WHS
        if WarehouseJournalLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [WarehouseJournalLine_PT.FieldNo("Variant Code")]:
                if WarehouseJournalLine_PT."Variant Code" <> '' then
                    FillVariantFieldsOnWhseJnlLine(WarehouseJournalLine_PT, ItemVariant_LT)
                else begin
                    WarehouseJournalLine_PT.Validate("BET FN Size Run", '');
                    WarehouseJournalLine_PT.Validate("BET FN Size", '');
                    WarehouseJournalLine_PT.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo_P = WarehouseJournalLine_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = WarehouseJournalLine_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = WarehouseJournalLine_PT.FieldNo("BET FN Colour")):
                if (WarehouseJournalLine_PT."BET FN Size Run" <> '') and (WarehouseJournalLine_PT."BET FN Size" <> '')
                    and (WarehouseJournalLine_PT."BET FN Colour" <> '')
                then begin
                    GetItemVariant_FN(ItemVariant_LT, WarehouseJournalLine_PT."Item No.", WarehouseJournalLine_PT."BET FN Size Run",
                                    WarehouseJournalLine_PT."BET FN Size", WarehouseJournalLine_PT."BET FN Colour", true);
                    if ItemVariant_LT.Code <> WarehouseJournalLine_PT."Variant Code" then
                        WarehouseJournalLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if WarehouseJournalLine_PT."Variant Code" <> '' then
                        WarehouseJournalLine_PT.Validate("Variant Code", '');
        end;
    end;

    /// <summary>
    /// GetItemVariant_FN.
    /// </summary>
    /// <param name="ItemVariant_PT">VAR Record "Item Variant".</param>
    /// <param name="ItemNo_P">Code[20].</param>
    /// <param name="SizeRunCode_P">Code[10].</param>
    /// <param name="SizeCode_P">Code[10].</param>
    /// <param name="ColourCode_P">Code[35].</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // beterna CLI 31.07.19 aus TAB7311 Warehouse Journal Line
        // Fashion WHS
        // BEDAV USC 15.10.15 ColourCode_P Code10 => Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
    end;

    /// <summary>
    /// OnBeforeValidateWhseDocumentType_FN.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="xWarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateWhseDocumentType_FN(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var xWarehouseJournalLine_PT: Record "Warehouse Journal Line"; CurrFieldNo_P: Integer)
    var
        Location_LT: Record Location;
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB7311 "Warehouse Journal Line" Whse. Document Type - OnValidate().
        // Fashion WHS
        if (Location_LT.Get(WarehouseJournalLine_PT."Location Code")) and
           (xWarehouseJournalLine_PT."Whse. Document Type" = WarehouseJournalLine_PT."Whse. Document Type"::"Whse. Journal") and
           (WarehouseJournalLine_PT."Whse. Document Type" <> WarehouseJournalLine_PT."Whse. Document Type"::"Whse. Journal") and
           (WarehouseJournalLine_PT."Whse. Document Type" <> WarehouseJournalLine_PT."Whse. Document Type"::"Whse. Phys. Inventory") and
           (WarehouseJournalLine_PT."From Bin Code" = Location_LT."Adjustment Bin Code")
        then
            WarehouseJournalLine_PT.Validate(WarehouseJournalLine_PT."From Zone Code", '');

        if WarehouseJournalLine_PT."Whse. Document Type" = WarehouseJournalLine_PT."Whse. Document Type"::Receipt then
            WarehouseJournalLine_PT.Validate(WarehouseJournalLine_PT."Entry Type", WarehouseJournalLine_PT."Entry Type"::"Positive Adjmt.");

        if WarehouseJournalLine_PT."Whse. Document Type" = WarehouseJournalLine_PT."Whse. Document Type"::Shipment then
            WarehouseJournalLine_PT.Validate(WarehouseJournalLine_PT."Entry Type", WarehouseJournalLine_PT."Entry Type"::"Negative Adjmt.");

        if (WarehouseJournalLine_PT."Whse. Document Type" <> xWarehouseJournalLine_PT."Whse. Document Type") and
           (WarehouseJournalLine_PT."Whse. Document Type" = WarehouseJournalLine_PT."Whse. Document Type"::"Whse. Journal")
        then
            WarehouseJournalLine_PT.Validate(WarehouseJournalLine_PT."Entry Type", WarehouseJournalLine_PT."Entry Type"::Movement);

    end;

    /// <summary>
    /// FillFNFieldsOnWhseJnlLineFromItem.
    /// </summary>
    /// <param name="WarehouseJournalLine">VAR Record "Warehouse Journal Line".</param>
    /// <param name="xWarehouseJournalLine">VAR Record "Warehouse Journal Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    /// <param name="Item">Record Item.</param>
    procedure FillFNFieldsOnWhseJnlLineFromItem(var WarehouseJournalLine: Record "Warehouse Journal Line"; var xWarehouseJournalLine: Record "Warehouse Journal Line"; CurrFieldNo: Integer; Item: Record Item)
    begin
        if WarehouseJournalLine."Item No." <> '' then begin
            WarehouseJournalLine."BET FN Item Category Code" := Item."Item Category Code";
            WarehouseJournalLine."BET FN Item No 2" := Item."No. 2";
        end else begin
            WarehouseJournalLine."BET FN Item Category Code" := '';
            WarehouseJournalLine."BET FN Item No 2" := '';
        end;
    end;

    /// <summary>
    /// GetItem.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    /// <param name="WarehouseJournalLine">VAR Record "Warehouse Journal Line".</param>
    /// <param name="xWarehouseJournalLine">VAR Record "Warehouse Journal Line".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure GetItem(var Item: Record Item; var WarehouseJournalLine: Record "Warehouse Journal Line"; var xWarehouseJournalLine: Record "Warehouse Journal Line"; CurrFieldNo: Integer)
    begin
        if (WarehouseJournalLine."Item No." <> '') then
            Item.Get(WarehouseJournalLine."Item No.");
    end;

    /// <summary>
    /// FillVariantFieldsOnWhseJnlLine.
    /// </summary>
    /// <param name="WarehouseJournalLine_PT">VAR Record "Warehouse Journal Line".</param>
    /// <param name="ItemVariant_LT">VAR Record "Item Variant".</param>
    procedure FillVariantFieldsOnWhseJnlLine(var WarehouseJournalLine_PT: Record "Warehouse Journal Line"; var ItemVariant_LT: Record "Item Variant")
    begin
        ItemVariant_LT.Get(WarehouseJournalLine_PT."Item No.", WarehouseJournalLine_PT."Variant Code");
        WarehouseJournalLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
        WarehouseJournalLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
        WarehouseJournalLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
        WarehouseJournalLine_PT.Validate("BET FN Size Run");
        WarehouseJournalLine_PT.Validate("BET FN Size");
        WarehouseJournalLine_PT.Validate("BET FN Colour");
    end;
}

