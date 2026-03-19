/// <summary>
/// [cronus-object-functions]
/// Codeunit contains functions that are related to codeunit 915 "Assembly Info-Pane Management".
/// Modules: 
/// </summary>
codeunit 5079418 "BET FN Assembly Line Functions"
{
    Access = Public;
    Permissions = tabledata "Assembly Line" = rmi,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Item Reference" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Production BOM Header" = r,
                      tabledata "Production BOM Line" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales & Receivables Setup" = r;

    /// <summary>
    /// Check the unit cost for an assembly header.
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    procedure CheckUnitCost_FN(var AssemblyHeader_PT: Record "Assembly Header")
    begin
        if AssemblyHeader_PT."Unit Cost" = 0 then
            AssemblyHeader_PT.UpdateUnitCost();

        AssemblyHeader_PT.TestField("Unit Cost");

        CheckAssemblyLinesUnitCost_FN(AssemblyHeader_PT);
    end;

    /// <summary>
    /// Check the unit cost for assembly lines.
    /// </summary>
    /// <param name="AssemblyHeader"></param>
    procedure CheckAssemblyLinesUnitCost_FN(AssemblyHeader: Record "Assembly Header")
    var
        AssemblyLine_LT: Record "Assembly Line";
        UnitCostDoNotExistErr: Label 'In the assembly order lines %1 does not exist Unit Cost (Item %2, %3 Variant).', Comment = '%1, %2, %3';
    begin
        AssemblyLine_LT.Reset();
        AssemblyLine_LT.SetRange("Document Type", AssemblyHeader."Document Type");
        AssemblyLine_LT.SetRange("Document No.", AssemblyHeader."No.");
        AssemblyLine_LT.SetRange("Unit Cost", 0);
        if not AssemblyLine_LT.IsEmpty() then begin
            AssemblyLine_LT.FindFirst();
            Error(UnitCostDoNotExistErr, AssemblyLine_LT."Document No.", AssemblyLine_LT."No.", AssemblyLine_LT."Variant Code");
        end;
    end;

    /// <summary>
    /// OnReplaceAsmLinesFromBOM_FN.
    /// </summary>
    /// <param name="AsmHeader_PT">VAR Record "Assembly Header".</param>
    /// <param name="TempAssemblyLine_PTT">Temporary VAR Record "Assembly Line".</param>
    /// <param name="IsHandled_P">VAR Boolean.</param>
    procedure OnReplaceAsmLinesFromBOM_FN(var AsmHeader_PT: Record "Assembly Header"; var TempAssemblyLine_PTT: Record "Assembly Line" temporary; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ProductionBOMLine_LT: Record "Production BOM Line";
    begin
        FashionSetup_LT.Get();
        if FashionSetup_LT."Assembly Order with Produc.Bom" then
            if SetLinkToProductionBOM(AsmHeader_PT, ProductionBOMLine_LT) then
                if ProductionBOMLine_LT.FindSet() then begin
                    repeat
                        InsertAsmLine(AsmHeader_PT, TempAssemblyLine_PTT, true);
                        AddProductionBOMLine2(AsmHeader_PT, TempAssemblyLine_PTT, true, ProductionBOMLine_LT, false);
                    until ProductionBOMLine_LT.Next() <= 0;
                    IsHandled_P := true
                end;
    end;

    local procedure SetLinkToProductionBOM(AssemblyHeader_PT: Record "Assembly Header"; var ProductionBOMLine_PT: Record "Production BOM Line"): Boolean
    var
        Item_LT: Record Item;
        ProductionBOMHeader_LT: Record "Production BOM Header";
    begin
        Item_LT.Get(AssemblyHeader_PT."Item No.");

        ProductionBOMHeader_LT.Reset();
        ProductionBOMHeader_LT.SetRange("BET FN Model No", AssemblyHeader_PT."Item No.");
        if ProductionBOMHeader_LT.FindLast() then begin
            ProductionBOMLine_PT.Reset();
            ProductionBOMLine_PT.SetRange("Production BOM No.", ProductionBOMHeader_LT."No.");
            ProductionBOMLine_PT.SetRange("BET FN Base BOM", false);
            ProductionBOMLine_PT.SetFilter("BET FN Model Variant", AssemblyHeader_PT."Variant Code");
            exit(true);
        end else
            exit(false);
    end;

    local procedure AddProductionBOMLine2(AsmHeader: Record "Assembly Header"; var AssemblyLine: Record "Assembly Line"; AsmLineRecordIsTemporary: Boolean; ProductionBOMLine_PT: Record "Production BOM Line"; ShowDueDateBeforeWorkDateMessage: Boolean)
    var
        DueDateBeforeWorkDateMsgShown: Boolean;
        SkipVerificationsThatChangeDatabase: Boolean;
    begin
        SkipVerificationsThatChangeDatabase := AsmLineRecordIsTemporary;
        AssemblyLine.SetSkipVerificationsThatChangeDatabase(SkipVerificationsThatChangeDatabase);
        AssemblyLine.Validate(Type, ProductionBOMLine_PT.Type);
        AssemblyLine.Validate("No.", ProductionBOMLine_PT."No.");

        AssemblyLine.Validate("Unit of Measure Code", ProductionBOMLine_PT."Unit of Measure Code");
        if AssemblyLine.Type <> AssemblyLine.Type::" " then
            AssemblyLine.Validate(
              "Quantity per",
              AssemblyLine.CalcBOMQuantity(
                ProductionBOMLine_PT.Type, ProductionBOMLine_PT."Quantity per", 1, AsmHeader."Qty. per Unit of Measure", AssemblyLine."Resource Usage Type"));
        AssemblyLine.Validate(
          Quantity,
          AssemblyLine.CalcBOMQuantity(
            ProductionBOMLine_PT.Type, ProductionBOMLine_PT."Quantity per", AsmHeader.Quantity, AsmHeader."Qty. per Unit of Measure", AssemblyLine."Resource Usage Type"));
        AssemblyLine.Validate(
          "Quantity to Consume",
          AssemblyLine.CalcBOMQuantity(
            ProductionBOMLine_PT.Type, ProductionBOMLine_PT."Quantity per", AsmHeader."Quantity to Assemble", AsmHeader."Qty. per Unit of Measure",
            AssemblyLine."Resource Usage Type"));
        AssemblyLine.ValidateDueDate(AsmHeader, AsmHeader."Starting Date", ShowDueDateBeforeWorkDateMessage);
        DueDateBeforeWorkDateMsgShown := (AssemblyLine."Due Date" < WorkDate()) and ShowDueDateBeforeWorkDateMessage;
        AssemblyLine.ValidateLeadTimeOffset(
          AsmHeader, ProductionBOMLine_PT."Lead-Time Offset", not DueDateBeforeWorkDateMsgShown and ShowDueDateBeforeWorkDateMessage);
        AssemblyLine.Description := ProductionBOMLine_PT.Description;
        AssemblyLine."Description 2" := AsmHeader."Description 2";
        if AssemblyLine.Type = AssemblyLine.Type::Item then
            AssemblyLine.Validate("Variant Code", ProductionBOMLine_PT."Variant Code");
        AssemblyLine.Position := ProductionBOMLine_PT.Position;
        AssemblyLine."Position 2" := ProductionBOMLine_PT."Position 2";
        AssemblyLine."Position 3" := ProductionBOMLine_PT."Position 3";
        if AsmHeader."Location Code" <> '' then
            if AssemblyLine.Type = AssemblyLine.Type::Item then
                AssemblyLine.Validate("Location Code", AsmHeader."Location Code");

        AssemblyLine.Modify(true);

    end;

    local procedure InsertAsmLine(AsmHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; AsmLineRecordIsTemporary_P: Boolean)
    var
        AssemblyLineManagement_LC: Codeunit "Assembly Line Management";
    begin
        // kopiert aus COD905
        AssemblyLine_PT.Init();
        AssemblyLine_PT."Document Type" := AsmHeader_PT."Document Type";
        AssemblyLine_PT."Document No." := AsmHeader_PT."No.";
        AssemblyLine_PT."Line No." := AssemblyLineManagement_LC.GetNextAsmLineNo(AssemblyLine_PT, AsmLineRecordIsTemporary_P);
        AssemblyLine_PT.Insert(true);

    end;

    /// <summary>
    ///Fill fashion fields inPostItemConsumption().
    /// </summary>
    /// <param name="AssemblyHeader_PT"></param>
    /// <param name="AssemblyLine_PT"></param>
    /// <param name="ItemJournalLine_PT"></param>
    procedure FillFNFieldsInPostItemConsumption(var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ItemJournalLine_PT: Record "Item Journal Line")
    var
        Item: Record Item;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        ItemJournalLine_PT.TestField("Item No.", AssemblyLine_PT."No.");
        ItemJournalLine_PT.TestField("Variant Code", AssemblyLine_PT."Variant Code");
        ItemJournalLine_PT."BET FN Colour" := AssemblyLine_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Size Run" := AssemblyLine_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := AssemblyLine_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Ident Nos Type Enum" := ItemJournalLine_PT."BET FN Ident Nos Type Enum"::GTIN;
        ItemJournalLine_PT."BET FN GTIN Code" := AssemblyLine_PT."BET FN GTIN Code";
        if Item.Get(AssemblyLine_PT."No.") then begin
            ItemJournalLine_PT."BET FN Brand" := Item."BET FN Brand";
            ItemJournalLine_PT."BET FN Division" := Item."BET FN Division";
            ItemJournalLine_PT."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            ItemJournalLine_PT."BET FN Vendor Item No 50" := Item."Vendor Item No.";
            ItemJournalLine_PT."BET FN Vendor No" := Item."Vendor No.";
        end;
        if ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" = '' then begin
            SalesReceivablesSetup.Get();
            ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup."VAT Bus. Posting Gr. (Price)";
        end;
        ItemJournalLine_PT."BET FN Source Document No" := AssemblyLine_PT."Document No.";
    end;

    /// <summary>
    ///Fill fashion fields inPostItemOutput().
    /// </summary>
    /// <param name="ItemJournalLine_PT"></param>
    /// <param name="AssemblyHeader_PT"></param>
    procedure FillFNFieldsInPostItemOutput(var ItemJournalLine_PT: Record "Item Journal Line"; var AssemblyHeader_PT: Record "Assembly Header")
    var
        Item: Record Item;
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
    begin
        ItemJournalLine_PT.TestField("Item No.", AssemblyHeader_PT."Item No.");
        ItemJournalLine_PT.TestField("Variant Code", AssemblyHeader_PT."Variant Code");
        ItemJournalLine_PT."BET FN Colour" := AssemblyHeader_PT."BET FN Colour";
        ItemJournalLine_PT."BET FN Size Run" := AssemblyHeader_PT."BET FN Size Run";
        ItemJournalLine_PT."BET FN Size" := AssemblyHeader_PT."BET FN Size";
        ItemJournalLine_PT."BET FN Ident Nos Type Enum" := ItemJournalLine_PT."BET FN Ident Nos Type Enum"::GTIN;
        ItemJournalLine_PT."BET FN GTIN Code" := AssemblyHeader_PT."BET FN GTIN Code";
        if Item.Get(AssemblyHeader_PT."Item No.") then begin
            ItemJournalLine_PT."BET FN Brand" := Item."BET FN Brand";
            ItemJournalLine_PT."BET FN Division" := Item."BET FN Division";
            ItemJournalLine_PT."BET FN Main Waregroup" := Item."BET FN Main Waregroup";
            ItemJournalLine_PT."BET FN Vendor Item No 50" := Item."Vendor Item No.";
            ItemJournalLine_PT."BET FN Vendor No" := Item."Vendor No.";
        end;
        if ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" = '' then begin
            SalesReceivablesSetup.Get();
            ItemJournalLine_PT."BET FN VAT Bus Posting Gr Pr" := SalesReceivablesSetup."VAT Bus. Posting Gr. (Price)";
        end;
        ItemJournalLine_PT."BET FN Source Document No" := AssemblyHeader_PT."No.";
    end;

    /// <summary>
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    /// <param name="CalledByFieldNo_P"></param>
    procedure VerifyFashionAttributes_FN(var AssemblyLine_PT: Record "Assembly Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        case true of
            CalledByFieldNo_P in [AssemblyLine_PT.FieldNo("Variant Code")]:
                if AssemblyLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(AssemblyLine_PT."No.", AssemblyLine_PT."Variant Code");
                    AssemblyLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                    AssemblyLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                    AssemblyLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                    AssemblyLine_PT.Validate("BET FN Size Run");
                    AssemblyLine_PT.Validate("BET FN Size");
                    AssemblyLine_PT.Validate("BET FN Colour");
                end else begin
                    AssemblyLine_PT.Validate("BET FN Size Run", '');
                    AssemblyLine_PT.Validate("BET FN Size", '');
                    AssemblyLine_PT.Validate("BET FN Colour", '');
                end;
            (CalledByFieldNo_P = AssemblyLine_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = AssemblyLine_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = AssemblyLine_PT.FieldNo("BET FN Colour")):
                if (AssemblyLine_PT."BET FN Size Run" <> '') and (AssemblyLine_PT."BET FN Size" <> '') and (AssemblyLine_PT."BET FN Colour" <> '') then begin
                    GetItemVariant_FN(ItemVariant_LT,
                                        AssemblyLine_PT."No.",
                                        AssemblyLine_PT."BET FN Size Run",
                                        AssemblyLine_PT."BET FN Size",
                                        AssemblyLine_PT."BET FN Colour",
                                        true);

                    if ItemVariant_LT.Code <> AssemblyLine_PT."Variant Code" then
                        AssemblyLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if AssemblyLine_PT."Variant Code" <> '' then
                        AssemblyLine_PT.Validate("Variant Code", '');
        end;
    end;

    /// <summary>
    /// 
    /// </summary>
    /// <param name="ItemVariant_PT"></param>
    /// <param name="ItemNo_P"></param>
    /// <param name="SizeRunCode_P"></param>
    /// <param name="SizeCode_P"></param>
    /// <param name="ColourCode_P"></param>
    /// <param name="ThrowError_P"></param>
    /// <returns></returns>
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1, %2, %3, %4, %5, %6, %7, %8';
    begin
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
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
    /// Aus TAB901 Assembly Line.
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    /// <returns></returns>
    procedure GetUnitPrice_FN(AssemblyLine_PT: Record "Assembly Line"): Decimal
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
    begin
        Clear(PurchPriceCalcFunctions_LC);
        Item_LT.Get(AssemblyLine_PT."No.");
        ItemVariant_LT.Get(AssemblyLine_PT."No.", AssemblyLine_PT."Variant Code");
        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchaseLine_LTT,
                                              Item_LT."Vendor No.",
                                              Item_LT."No.",
                                              ItemVariant_LT,
                                              '',
                                              WorkDate(),
                                              Item_LT."Base Unit of Measure",
                                              '');

        exit(TempPurchaseLine_LTT."Direct Unit Cost");
    end;

    /// <summary>
    /// Aus TAB901 Assembly Line.
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    [Obsolete('#38558: replaced by GetGTIN, switch to the new function immediately.', '26.3')]
    procedure GetEAN(var AssemblyLine_PT: Record "Assembly Line")
    var
#pragma warning disable AL0432    
        EAN_LT: Record "BET FN EAN";
#pragma warning restore AL0432        
    begin
        if (AssemblyLine_PT."Variant Code" = '') or (AssemblyLine_PT.Type <> AssemblyLine_PT.Type::Item) then
            exit;

        EAN_LT.Reset();
        EAN_LT.SetCurrentKey("Item No.", "Variant Code");
        EAN_LT.SetRange("Item No.", AssemblyLine_PT."No.");
        EAN_LT.SetRange("Variant Code", AssemblyLine_PT."Variant Code");
        if EAN_LT.Find('-') and (EAN_LT.Next() = 0) then
            AssemblyLine_PT."BET FN EAN Code" := EAN_LT.Code
    end;

    procedure GetGTIN(var AssemblyLine: Record "Assembly Line")
    var
        ItemReference: Record "Item Reference";
    begin
        if (AssemblyLine."Variant Code" = '') or (AssemblyLine.Type <> AssemblyLine.Type::Item) then
            exit;

        ItemReference.Reset();
        ItemReference.SetCurrentKey("Item No.", "Variant Code");
        ItemReference.SetRange("Item No.", AssemblyLine."No.");
        ItemReference.SetRange("Variant Code", AssemblyLine."Variant Code");
        ItemReference.BETFNSetGTINReferenceTypeFilter();

        if ItemReference.Find('-') and (ItemReference.Next() = 0) then
            AssemblyLine."BET FN GTIN Code" := ItemReference."Reference No.";
    end;

    /// <summary>
    /// AssemblyLineFunctions_LC: Codeunit "Assembly Line Functions";
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    /// <param name="Item_PT"></param>
    /// <param name="AssemblyHeader_PT"></param>
    procedure OnAfterCopyFromItem_FN(var AssemblyLine_PT: Record "Assembly Line"; Item_PT: Record Item; AssemblyHeader_PT: Record "Assembly Header")
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        AssemblyLine_PT."BET FN Item No 2" := Item_PT."No. 2";
        AssemblyLineFunctions_LC.GetGTIN(AssemblyLine_PT);

    end;

    /// <summary>
    /// Übernommen aus TAB901 "Assembly Line" Location Code - OnValidate().
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    /// <param name="xAssemblyLine_PT"></param>
    /// <param name="CurrFieldNo_P"></param>
    procedure OnAfterValidateLocationCode_FN(var AssemblyLine_PT: Record "Assembly Line"; var xAssemblyLine_PT: Record "Assembly Line"; CurrFieldNo_P: Integer)
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        if AssemblyLine_PT."Unit Cost" = 0 then
            AssemblyLine_PT."Unit Cost" := AssemblyLineFunctions_LC.GetUnitPrice_FN(AssemblyLine_PT);
    end;

    /// <summary>
    /// Übernommen aus TAB901 "Assembly Line" Variant Code - OnValidate().
    /// </summary>
    /// <param name="AssemblyLine_PT"></param>
    /// <param name="xAssemblyLine_PT"></param>
    /// <param name="CurrFieldNo_P"></param>
    procedure OnAfterValidateVariantCode_FN(var AssemblyLine_PT: Record "Assembly Line"; var xAssemblyLine_PT: Record "Assembly Line"; CurrFieldNo_P: Integer)
    var
        AssemblyLineFunctions_LC: Codeunit "BET FN Assembly Line Functions";
    begin
        case AssemblyLine_PT.Type of
            AssemblyLine_PT.Type::Item:
                begin
                    AssemblyLineFunctions_LC.VerifyFashionAttributes_FN(AssemblyLine_PT, AssemblyLine_PT.FieldNo(AssemblyLine_PT."Variant Code"));
                    AssemblyLineFunctions_LC.GetGTIN(AssemblyLine_PT);
                end;
        end;

        if AssemblyLine_PT."Unit Cost" = 0 then
            AssemblyLine_PT."Unit Cost" := AssemblyLineFunctions_LC.GetUnitPrice_FN(AssemblyLine_PT);
    end;

    /// <summary>
    /// ValidateGTINCode_FN.
    /// </summary>
    /// <param name="AssemblyLine"></param>
    /// <param name="xAssemblyLine"></param>
    procedure ValidateGTINCode_FN(var AssemblyLine: Record "Assembly Line"; var xAssemblyLine: Record "Assembly Line")
    var
        AssemblyLine_LT: Record "Assembly Line";
        ItemReference: Record "Item Reference";
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        AssemblyLine.TestField(Type, AssemblyLine.Type::Item);
        if (AssemblyLine."BET FN GTIN Code" <> '') and (AssemblyLine."BET FN GTIN Code" <> xAssemblyLine."BET FN GTIN Code") then begin
            BETFNFashionCheckMgt.CheckGTINCode(AssemblyLine."BET FN GTIN Code", true);

            ItemReference.Reset();
            ItemReference.BETFNSetGTINReferenceTypeFilter();
            ItemReference.SetRange("Reference No.", AssemblyLine."BET FN GTIN Code");
            ItemReference.FindFirst();

            case ItemReference."Reference Type" of
                "Item Reference Type"::"BET FN GTIN":
                    begin
                        AssemblyLine_LT := AssemblyLine;
                        AssemblyLine.Validate("No.", ItemReference."Item No.");
                        AssemblyLine.Validate("Variant Code", ItemReference."Variant Code");
                        AssemblyLine."BET FN GTIN Code" := AssemblyLine_LT."BET FN GTIN Code";
                    end;
            end;
        end;
    end;

    /// <summary>
    /// LookupItemNo2_FN.
    /// </summary>
    /// <param name="AssemblyLine"></param>
    procedure LookupItemNo2_FN(var AssemblyLine: Record "Assembly Line")
    var
        Item_LT: Record Item;
    begin
        Item_LT.Reset();
        if (AssemblyLine."No." <> '') then
            Item_LT.Get(AssemblyLine."No.");
        if Page.RunModal(0, Item_LT) = Action::LookupOK then
            AssemblyLine.Validate("BET FN Item No 2", Item_LT."No. 2");
    end;

    /// <summary>
    /// ValidateItemNo2_FN.
    /// </summary>
    /// <param name="AssemblyLine"></param>
    procedure ValidateItemNo2_FN(var AssemblyLine: Record "Assembly Line")
    var
        Item_LT: Record Item;
        NoIsNotUniqueErr: Label 'No. 2 is not unique.';
    begin
        if AssemblyLine."BET FN Item No 2" <> '' then begin
            Item_LT.Reset();
            Item_LT.SetCurrentKey("No. 2");
            Item_LT.SetRange("No. 2", AssemblyLine."BET FN Item No 2");
            if Item_LT.Find('-') and (Item_LT.Next() = 0) then
                AssemblyLine.Validate("No.", Item_LT."No.")
            else
                Error(NoIsNotUniqueErr);
        end;
    end;
}

