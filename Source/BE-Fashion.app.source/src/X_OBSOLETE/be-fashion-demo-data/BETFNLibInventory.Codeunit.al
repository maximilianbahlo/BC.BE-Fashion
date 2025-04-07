/// <summary>
/// Codeunit BET FN Lib. Inventory (ID 5079289).
/// </summary>
codeunit 5079289 "BET FN Lib. Inventory"
{
    ObsoleteState = Pending;
    ObsoleteReason = '#34140 - Replaced by Fashion Demo Data app.';
    ObsoleteTag = '24.5';

    var
        LibraryERM: Codeunit "BET FN Lib. ERM";
        LibraryUtility: Codeunit "BET FN Lib. Utility";


    /// <summary>
    /// CreateItemWithoutVAT.
    /// </summary>
    /// <param name="Item">VAR Record Item.</param>
    procedure CreateItemWithoutVAT(var Item: Record Item)
    var
        GeneralPostingSetup: Record "General Posting Setup";
        InventoryPostingGroup: Record "Inventory Posting Group";
        InventorySetup: Record "Inventory Setup";
        ItemUnitOfMeasure: Record "Item Unit of Measure";
        TaxGroup: Record "Tax Group";
    begin
        ItemNoSeriesSetup(InventorySetup);
        Clear(Item);
        Item.Insert(true);

        CreateItemUnitOfMeasure(ItemUnitOfMeasure, Item."No.", '', 1);
        LibraryERM.FindGeneralPostingSetupInvtFull(GeneralPostingSetup);

        if not InventoryPostingGroup.FindFirst() then
            CreateInventoryPostingGroup(InventoryPostingGroup);

        Item.Validate(Description, Item."No.");  // Validation Description as No. because value is not important.
        Item.Validate("Base Unit of Measure", ItemUnitOfMeasure.Code);
        Item.Validate("Gen. Prod. Posting Group", GeneralPostingSetup."Gen. Prod. Posting Group");
        Item.Validate("Inventory Posting Group", InventoryPostingGroup.Code);

        if TaxGroup.FindFirst() then
            Item.Validate("Tax Group Code", TaxGroup.Code);

        Item.Modify(true);
    end;

    local procedure ItemNoSeriesSetup(var InventorySetup: Record "Inventory Setup")
    var
        NoSeriesCode: Code[20];
    begin
        InventorySetup.Get();
        NoSeriesCode := LibraryUtility.GetGlobalNoSeriesCode();
        if NoSeriesCode <> InventorySetup."Item Nos." then begin
            InventorySetup.Validate("Item Nos.", LibraryUtility.GetGlobalNoSeriesCode());
            InventorySetup.Modify(true);
        end;
    end;

    /// <summary>
    /// CreateItemUnitOfMeasure.
    /// </summary>
    /// <param name="ItemUnitOfMeasure">VAR Record "Item Unit of Measure".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="UnitOfMeasureCode">Code[10].</param>
    /// <param name="QtyPerUoM">Decimal.</param>
    procedure CreateItemUnitOfMeasure(var ItemUnitOfMeasure: Record "Item Unit of Measure"; ItemNo: Code[20]; UnitOfMeasureCode: Code[10]; QtyPerUoM: Decimal)
    begin
        CreateItemUnitOfMeasure(ItemUnitOfMeasure, ItemNo, UnitOfMeasureCode, QtyPerUoM, 0);
    end;

    /// <summary>
    /// CreateItemUnitOfMeasure.
    /// </summary>
    /// <param name="ItemUnitOfMeasure">VAR Record "Item Unit of Measure".</param>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="UnitOfMeasureCode">Code[10].</param>
    /// <param name="QtyPerUoM">Decimal.</param>
    /// <param name="QtyRndPrecision">Decimal.</param>
    procedure CreateItemUnitOfMeasure(var ItemUnitOfMeasure: Record "Item Unit of Measure"; ItemNo: Code[20]; UnitOfMeasureCode: Code[10]; QtyPerUoM: Decimal; QtyRndPrecision: Decimal)
    var
        UnitOfMeasure: Record "Unit of Measure";
    begin
        ItemUnitOfMeasure.Init();
        ItemUnitOfMeasure.Validate("Item No.", ItemNo);

        // The if condition is important because it grants flexibility to the function.
        if UnitOfMeasureCode = '' then begin
            UnitOfMeasure.SetFilter(Code, '<>%1', UnitOfMeasureCode);
            UnitOfMeasure.FindFirst();
            ItemUnitOfMeasure.Validate(Code, UnitOfMeasure.Code);
        end else
            ItemUnitOfMeasure.Validate(Code, UnitOfMeasureCode);
        if QtyPerUoM = 0 then
            QtyPerUoM := 1;
        ItemUnitOfMeasure.Validate("Qty. per Unit of Measure", QtyPerUoM);

        if QtyRndPrecision <> 0 then
            ItemUnitOfMeasure.Validate("Qty. Rounding Precision", QtyRndPrecision);
        ItemUnitOfMeasure.Insert(true);
    end;

    /// <summary>
    /// CreateInventoryPostingGroup.
    /// </summary>
    /// <param name="InventoryPostingGroup">VAR Record "Inventory Posting Group".</param>
    procedure CreateInventoryPostingGroup(var InventoryPostingGroup: Record "Inventory Posting Group")
    begin
        Clear(InventoryPostingGroup);
        InventoryPostingGroup.Init();
        InventoryPostingGroup.Validate(Code,
          LibraryUtility.GenerateRandomCode(InventoryPostingGroup.FieldNo(Code), Database::"Inventory Posting Group"));
        InventoryPostingGroup.Validate(Description, InventoryPostingGroup.Code);
        InventoryPostingGroup.Insert(true);
    end;
}