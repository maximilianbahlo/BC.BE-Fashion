/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407731 "BET FN Component Providing Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Component Prov Dtl Ln" = rmi,
        tabledata "BET FN Component Providing Hdr" = r,
        tabledata "BET FN Component Providing Ln" = rmi,
        tabledata "BET FN Fashion Setup" = rm,
        tabledata "BET FN Purchase Component Line" = rim,
        tabledata "Item" = r,
        tabledata "Item Variant" = r,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = r,
        tabledata "Transfer Line" = r;

    var
        TEMPPurchaseComponentLine_GTT: Record "BET FN Purchase Component Line" temporary;
        SkipDefaultProcessing_G: Boolean;

    /// <summary>
    /// SetSkipDefaultProcessing.
    /// </summary>
    /// <param name="SkipDefaultProcessing_P">Boolean.</param>
    procedure SetSkipDefaultProcessing(SkipDefaultProcessing_P: Boolean)
    begin
        SkipDefaultProcessing_G := SkipDefaultProcessing_P;
    end;

    /// <summary>
    /// SetTempPurchaseComponentLine.
    /// </summary>
    /// <param name="TEMPPurchaseComponentLine_PTT">Temporary VAR Record "BET FN Purchase Component Line".</param>
    procedure SetTempPurchaseComponentLine(var TEMPPurchaseComponentLine_PTT: Record "BET FN Purchase Component Line" temporary)
    begin
        TEMPPurchaseComponentLine_GTT.Copy(TEMPPurchaseComponentLine_PTT, true);
    end;

    /// <summary>
    /// Handles activating component providing setup.
    /// </summary>
    /// <param name="BETFNProvidingSetup">VAR Record "BET FN Providing Setup".</param>
    /// <param name="xBETFNProvidingSetup">Record "BET FN Providing Setup".</param>
    internal procedure HandleComponentProvidingActivation(var BETFNProvidingSetup: Record "BET FN Providing Setup"; xBETFNProvidingSetup: Record "BET FN Providing Setup")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        UseProductionBOMQst: Label 'Do you want to use Production BOM for component providing? If you choose Yes, the Use FN Production Handling flag in BE-terna Fashion Setup will be checked. Choose No to use BOM Component.';
    begin
        if not BETFNProvidingSetup."Component Providing active" or (BETFNProvidingSetup."Component Providing active" = xBETFNProvidingSetup."Component Providing active") then
            exit;

        if ConfirmManagement.GetResponse(UseProductionBOMQst, true) then begin
            BETFNFashionSetup.Get();
            if not BETFNFashionSetup."Use FN Production Handling" then begin
                BETFNFashionSetup.Validate("Use FN Production Handling", true);
                BETFNFashionSetup.Modify(true);
            end;
        end else
            BETFNProvidingSetup.Validate("Enable Standard Bom Component", true);
    end;

    /// <summary>
    /// CreateComponentProvidingLinesFromPurchaseOrder.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    procedure CreateComponentProvidingLinesFromPurchaseOrder(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr")
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        MODPurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
        TEMPPurchaseComponentLine_LTT: Record "BET FN Purchase Component Line" temporary;
        Item: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        GetPurchaseComponentLines_LP: Page "BET FN Get Purchase Comp Lns";
        DetailLineNo_L: Integer;
        LineNo_L: Integer;
        CreateMaterialResourcingTxt: Label 'Create Material Resourcing';
        IsHandled: Boolean;
    begin

        if SkipDefaultProcessing_G then begin
            TEMPPurchaseComponentLine_LTT.Reset();
            TEMPPurchaseComponentLine_LTT.DeleteAll();
            TEMPPurchaseComponentLine_LTT.Copy(TEMPPurchaseComponentLine_GTT, true);
        end else begin

            OnBeforeCheckCompProvHeader(ComponentProvidingHeader_PT, IsHandled);
            if not IsHandled then begin
                ComponentProvidingHeader_PT.TestField("No.");
                ComponentProvidingHeader_PT.TestField("Providing Registered", false);

                if not ComponentProvidingHeader_PT."Weekly Planning" then
                    ComponentProvidingHeader_PT.TestField("Vendor No.")
                else
                    ComponentProvidingHeader_PT.TestField("Purchase Order No.", '');
            end;
            PurchaseComponentLine_LT.Reset();
            PurchaseComponentLine_LT.SetCurrentKey("Vendor Component Location Code", "In Providing Document");
            PurchaseComponentLine_LT.FilterGroup(2);
            PurchaseComponentLine_LT.SetRange("In Providing Document", false);
            PurchaseComponentLine_LT.SetFilter("Outstanding Quantity (Base)", '<>%1', 0);
            PurchaseComponentLine_LT.SetFilter("Document No.", ComponentProvidingHeader_PT."Purchase Order No.");

            if not ComponentProvidingHeader_PT."Weekly Planning" then
                PurchaseComponentLine_LT.SetRange("Vendor Component Location Code", ComponentProvidingHeader_PT."Vendor Component Location Code");

            if ComponentProvidingHeader_PT."Providing Date Filter" <> 0D then
                PurchaseComponentLine_LT.SetRange("Providing Date", 0D, ComponentProvidingHeader_PT."Providing Date Filter");

            OnAfterFilterPurchComponentLine(PurchaseComponentLine_LT, ComponentProvidingHeader_PT);

            PurchaseComponentLine_LT.FilterGroup(0);

            Clear(GetPurchaseComponentLines_LP);
            GetPurchaseComponentLines_LP.SetTableView(PurchaseComponentLine_LT);
            GetPurchaseComponentLines_LP.LookupMode(true);
            if GetPurchaseComponentLines_LP.RunModal() <> Action::LookupOK then
                exit;

            TEMPPurchaseComponentLine_LTT.Reset();
            TEMPPurchaseComponentLine_LTT.DeleteAll();

            GetPurchaseComponentLines_LP.GetTemporayTable(TEMPPurchaseComponentLine_LTT);
        end;

        TEMPPurchaseComponentLine_LTT.Reset();
        TEMPPurchaseComponentLine_LTT.SetCurrentKey("Item No.", "Variant Code");
        if TEMPPurchaseComponentLine_LTT.FindSet(true) then begin

            DialogMgt_LC.OpenDialog(TEMPPurchaseComponentLine_LTT.Count(), CreateMaterialResourcingTxt);

            Clear(LineNo_L);

            ComponentProvidingLine_LT.Reset();
            ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
            if ComponentProvidingLine_LT.FindLast() then
                LineNo_L := ComponentProvidingLine_LT."Line No.";

            repeat
                PurchaseComponentLine_LT.Get(TEMPPurchaseComponentLine_LTT."Document Type", TEMPPurchaseComponentLine_LTT."Document No.", TEMPPurchaseComponentLine_LTT."Document Line No.", TEMPPurchaseComponentLine_LTT."Line No.");
                PurchaseComponentLine_LT.TestField("Item No.");
                PurchaseComponentLine_LT.TestField("Variant Code");

                if PurchaseComponentLine_LT."Outstanding Quantity (Base)" <> 0 then begin
                    ComponentProvidingLine_LT.Reset();
                    ComponentProvidingLine_LT.SetCurrentKey("Item No.", "Variant Code");
                    ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
                    ComponentProvidingLine_LT.SetRange("Item No.", PurchaseComponentLine_LT."Item No.");
                    ComponentProvidingLine_LT.SetRange("Variant Code", PurchaseComponentLine_LT."Variant Code");
                    ComponentProvidingLine_LT.SetRange("Component Base Unit of Measure", PurchaseComponentLine_LT."Unit of Measure Code");

                    Item.Get(PurchaseComponentLine_LT."Item No.");
                    if Item."Lot Nos." <> '' then
                        ComponentProvidingLine_LT.SetRange("Lot No.", PurchaseComponentLine_LT."Lot No.");

                    OnAfterSetFiltersOnBeforeInsertLine(ComponentProvidingLine_LT, PurchaseComponentLine_LT);

                    if not ComponentProvidingLine_LT.FindFirst() then begin
                        ComponentProvidingLine_LT.Init();
                        ComponentProvidingLine_LT."Document No." := ComponentProvidingHeader_PT."No.";
                        LineNo_L += 10000;
                        ComponentProvidingLine_LT."Line No." := LineNo_L;
                        ComponentProvidingLine_LT.Insert(true);
                        ComponentProvidingLine_LT.Validate("Item No.", PurchaseComponentLine_LT."Item No.");
                        ComponentProvidingLine_LT.Validate("Variant Code", PurchaseComponentLine_LT."Variant Code");
                        ComponentProvidingLine_LT."Component Location Code" := PurchaseComponentLine_LT."Component Location Code";
                        ComponentProvidingLine_LT."Component Base Unit of Measure" := PurchaseComponentLine_LT."Unit of Measure Code";
                        ComponentProvidingLine_LT."Lot No." := PurchaseComponentLine_LT."Lot No.";
                        ComponentProvidingLine_LT."Vendor Component Location Code" := PurchaseComponentLine_LT."Vendor Component Location Code";

                        OnAfterInsertCompProvLine(ComponentProvidingLine_LT, PurchaseComponentLine_LT);
                    end;

                    ComponentProvidingLine_LT."Quantity Reqiured (Base)" += PurchaseComponentLine_LT."Outstanding Quantity (Base)";
                    ComponentProvidingLine_LT.Modify();

                    Clear(DetailLineNo_L);

                    CompProvidingDetailLine_LT.Init();
                    CompProvidingDetailLine_LT.SetRange("Document No.", ComponentProvidingLine_LT."Document No.");
                    CompProvidingDetailLine_LT.SetRange("Document Line No.", ComponentProvidingLine_LT."Line No.");
                    if CompProvidingDetailLine_LT.FindLast() then
                        DetailLineNo_L := CompProvidingDetailLine_LT."Line No.";

                    CompProvidingDetailLine_LT.Init();
                    CompProvidingDetailLine_LT."Document No." := ComponentProvidingLine_LT."Document No.";
                    CompProvidingDetailLine_LT."Document Line No." := ComponentProvidingLine_LT."Line No.";
                    DetailLineNo_L += 10000;
                    CompProvidingDetailLine_LT."Line No." := DetailLineNo_L;
                    CompProvidingDetailLine_LT."Purch. Comp. Document Type" := PurchaseComponentLine_LT."Document Type";
                    CompProvidingDetailLine_LT."Purch. Comp. Document No." := PurchaseComponentLine_LT."Document No.";
                    CompProvidingDetailLine_LT."Purch. Comp. Document Line No." := PurchaseComponentLine_LT."Document Line No.";
                    CompProvidingDetailLine_LT."Purch. Comp. Line No." := PurchaseComponentLine_LT."Line No.";
                    CompProvidingDetailLine_LT."Vendor Component Location Code" := PurchaseComponentLine_LT."Vendor Component Location Code";
                    CompProvidingDetailLine_LT."Quantity Provided" := PurchaseComponentLine_LT."Outstanding Quantity";    //hier nicht mit Basis rechnen!

                    OnBeforeInsertDetailLine(CompProvidingDetailLine_LT, ComponentProvidingLine_LT, PurchaseComponentLine_LT);

                    CompProvidingDetailLine_LT.Insert();

                    //damit eine Komponentenzeile nicht mehrfach in einem Beistellungsbeleg landen kann
                    IsHandled := false;
                    OnBeforeSetPurchCompLineInProvidingDoc(PurchaseComponentLine_LT, ComponentProvidingHeader_PT, IsHandled);
                    if not IsHandled then
                        if not ComponentProvidingHeader_PT."Weekly Planning" then begin
                            MODPurchaseComponentLine_LT.Get(PurchaseComponentLine_LT."Document Type", PurchaseComponentLine_LT."Document No.", PurchaseComponentLine_LT."Document Line No.", PurchaseComponentLine_LT."Line No.");
                            MODPurchaseComponentLine_LT."In Providing Document" := true;
                            MODPurchaseComponentLine_LT.Modify();
                        end;
                end;

                DialogMgt_LC.UpdateDialog(0);

            until TEMPPurchaseComponentLine_LTT.Next() = 0;

            DialogMgt_LC.CloseDialog();
        end;

        OnAfterCreateCompProvLinesFromPurchaseOrder(ComponentProvidingHeader_PT);

        //### Berechnung der Bestände und Vorbelegung der Mengen
        UpdateInventory(ComponentProvidingHeader_PT, false, false);
    end;

    /// <summary>
    /// UpdateInventory.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="ShowDialog_P">Boolean.</param>
    /// <param name="ConfirmIfCalcQuantity_P">Boolean.</param>
    procedure UpdateInventory(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; ShowDialog_P: Boolean; ConfirmIfCalcQuantity_P: Boolean)
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateQuantity_L: Boolean;
        CalculateProposalForQtyToTransferQst: Label 'Calculate proposal for quantity to transfer and quantity to provide? Existing quantities will be deleted.';
        UpdateInventoryQst: Label 'Update inventory?';
        UpdateInventoryTxt: Label 'Update inventory';
    begin
        ComponentProvidingHeader_PT.TestField("Providing Registered", false);

        if ShowDialog_P then
            if not ConfirmManagement.GetResponse(UpdateInventoryQst, false) then
                exit;

        UpdateQuantity_L := true;
        if ConfirmIfCalcQuantity_P then
            UpdateQuantity_L := ConfirmManagement.GetResponse(CalculateProposalForQtyToTransferQst, true);

        ComponentProvidingLine_LT.Reset();
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if ComponentProvidingLine_LT.FindSet(true) then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenDialog(ComponentProvidingLine_LT.Count(), UpdateInventoryTxt);

            repeat
                Item_LT.Get(ComponentProvidingLine_LT."Item No.");

                UpdateInventoryForOneLine(ComponentProvidingHeader_PT, ComponentProvidingLine_LT, UpdateQuantity_L);
                ComponentProvidingLine_LT.Modify();

                if ShowDialog_P then
                    DialogMgt_LC.UpdateDialog(0);
            until ComponentProvidingLine_LT.Next() = 0;

            if ShowDialog_P then
                DialogMgt_LC.CloseDialog();
        end;
    end;

    /// <summary>
    /// UpdateInventoryForOneLine.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    /// <param name="ComponentProvidingLine_PT">VAR Record "BET FN Component Providing Ln".</param>
    /// <param name="CalcQuantity_P">Boolean.</param>
    procedure UpdateInventoryForOneLine(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; var ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; CalcQuantity_P: Boolean)
    var
        Inventory_L: Decimal;
        QtyToTransfer_L: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeUpdateInventoryForOneLine(ComponentProvidingHeader_PT, ComponentProvidingLine_PT, CalcQuantity_P, IsHandled);
        if IsHandled then
            exit;

        ComponentProvidingLine_PT.TestField("Providing Registered", false);
        ComponentProvidingLine_PT.TestField("Component Location Code");
        ComponentProvidingLine_PT.TestField("Qty. per Unit of Measure");
        if not ComponentProvidingHeader_PT."Weekly Planning" then
            ComponentProvidingHeader_PT.TestField("Vendor Component Location Code");

        // for weekly planning, set vendor component location code from line if not already set
        if ComponentProvidingLine_PT."Vendor Component Location Code" = '' then
            ComponentProvidingLine_PT."Vendor Component Location Code" := ComponentProvidingHeader_PT."Vendor Component Location Code";

        if not ComponentProvidingHeader_PT."Weekly Planning" then
            ComponentProvidingHeader_PT.TestField("Vendor Component Location Code", ComponentProvidingLine_PT."Vendor Component Location Code");

        ComponentProvidingLine_PT.TestField("Vendor Component Location Code");

        //### Bestand Rohwarenlager:
        Inventory_L := CalculateInventory(ComponentProvidingLine_PT,
                                            ComponentProvidingLine_PT."Item No.",
                                           ComponentProvidingLine_PT."Variant Code",
                                           ComponentProvidingLine_PT."Lot No.",
                                           ComponentProvidingLine_PT."Component Location Code");

        QtyToTransfer_L := CalculateQuantityToTransfer2(ComponentProvidingLine_PT,
                                                        ComponentProvidingLine_PT."Item No.",
                                                        ComponentProvidingLine_PT."Variant Code",
                                                        ComponentProvidingLine_PT."Lot No.",
                                                        ComponentProvidingLine_PT."Component Location Code");

        ComponentProvidingLine_PT."Inv. Qty. Comp. Loc. (Base)" := Inventory_L - QtyToTransfer_L;


        if ComponentProvidingHeader_PT."Weekly Planning" then
            CalcValuesWeeklyPlan(ComponentProvidingLine_PT)
        else begin
            // Bestand Produzentenlager:
            ComponentProvidingLine_PT."Inv.Qty. Vend. Location (Base)" := CalculateInventory(ComponentProvidingLine_PT,
                                                                                              ComponentProvidingLine_PT."Item No.",
                                                                                              ComponentProvidingLine_PT."Variant Code",
                                                                                              ComponentProvidingLine_PT."Lot No.",
                                                                                              ComponentProvidingLine_PT."Vendor Component Location Code");

            // bereitgestellte Menge:
            ComponentProvidingLine_PT.Validate("Quantity Provided (Base)", CalculateProvidedQuantity2(ComponentProvidingLine_PT,
                                                                                                      ComponentProvidingLine_PT."Item No.",
                                                                                                      ComponentProvidingLine_PT."Variant Code",
                                                                                                      ComponentProvidingLine_PT."Lot No.",
                                                                                                      ComponentProvidingLine_PT."Vendor Component Location Code"));

            // Umlagerungseingang auf Produzentenlager:
            ComponentProvidingLine_PT."Qty. in Transf (Vendor) (Base)" := CalculateQuantityInTransit2(ComponentProvidingLine_PT,
                                                                                                      ComponentProvidingLine_PT."Item No.",
                                                                                                      ComponentProvidingLine_PT."Variant Code",
                                                                                                      ComponentProvidingLine_PT."Lot No.",
                                                                                                      ComponentProvidingLine_PT."Vendor Component Location Code");
        end;

        ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" := ComponentProvidingLine_PT."Inv.Qty. Vend. Location (Base)" +
                                                                    ComponentProvidingLine_PT."Qty. in Transf (Vendor) (Base)" -
                                                                    ComponentProvidingLine_PT."Quantity Provided (Base)";
        if ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" < 0 then
            ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" := 0;

        //### Vorbelegung der Eingabefelder...
        if CalcQuantity_P then begin
            if ComponentProvidingLine_PT."Quantity Reqiured (Base)" = 0 then begin
                //### wenn kein Bedarf: keine Vorbelegungen
                ComponentProvidingLine_PT.Validate("Quantity to Transfer (Base)", 0);
                ComponentProvidingLine_PT.Validate("Quantity to Provide (Base)", 0);
            end else begin

                //########################
                //### Menge umzulagern ###
                //########################

                //### Verfügbare Menge Produzent reicht nicht:
                if ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" < ComponentProvidingLine_PT."Quantity Reqiured (Base)" then begin
                    //### Bestand RWL > Bedarf: Bedarf umlagern
                    if ComponentProvidingLine_PT."Inv. Qty. Comp. Loc. (Base)" >= ComponentProvidingLine_PT."Quantity Reqiured (Base)" then
                        ComponentProvidingLine_PT.Validate("Quantity to Transfer (Base)", ComponentProvidingLine_PT."Quantity Reqiured (Base)")
                    else
                        //### sonst kompletten Bestand RWL umlagern
                        ComponentProvidingLine_PT.Validate("Quantity to Transfer (Base)", ComponentProvidingLine_PT."Inv. Qty. Comp. Loc. (Base)");
                end else
                    //### Verfügbare Menge Produzent reicht: nichts umlagern
                    ComponentProvidingLine_PT.Validate("Quantity to Transfer (Base)", 0);

                if ComponentProvidingLine_PT."Quantity to Transfer (Base)" < 0 then
                    ComponentProvidingLine_PT.Validate("Quantity to Transfer (Base)", 0);

                //#############################
                //### Menge bereitzustellen ###
                //#############################

                //### wenn verf. Menge + umzulagernde Menge >= Bedarf:  Menge Bereitstellung := Bedarf
                if (ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" + ComponentProvidingLine_PT."Quantity to Transfer (Base)") >= ComponentProvidingLine_PT."Quantity Reqiured (Base)" then
                    //### bereitszustellende Menge:
                    ComponentProvidingLine_PT.Validate("Quantity to Provide (Base)", ComponentProvidingLine_PT."Quantity Reqiured (Base)")
                else
                    //### Bedarf kann nicht gedeckt werden: Bereitstellung auf Maximum
                    ComponentProvidingLine_PT.Validate("Quantity to Provide (Base)", ComponentProvidingLine_PT."Avail. Qty. (Vendor) (Base)" + ComponentProvidingLine_PT."Quantity to Transfer (Base)");
                if ComponentProvidingLine_PT."Quantity to Provide (Base)" < 0 then
                    ComponentProvidingLine_PT.Validate("Quantity to Provide (Base)", 0);
            end;

            ComponentProvidingLine_PT."Balance to Provide" := ComponentProvidingLine_PT."Quantity to Provide";
            ComponentProvidingLine_PT."Balance to Provide (Base)" := ComponentProvidingLine_PT."Quantity to Provide (Base)";
            ComponentProvidingLine_PT."Balance to Transfer" := ComponentProvidingLine_PT."Quantity to Transfer";
            ComponentProvidingLine_PT."Balance to Transfer (Base)" := ComponentProvidingLine_PT."Quantity to Transfer (Base)";
        end;

        ComponentProvidingLine_PT."Qty. To Provide" := ComponentProvidingLine_PT."Quantity to Provide (Base)";

        OnAfterUpdateInventoryForOneLine(ComponentProvidingHeader_PT, ComponentProvidingLine_PT);
    end;

    local procedure InitCompProvItemSelFromCompProvLine(var TempBETFNCompProvItemSel: Record "BET FN Comp. Prov. Item Sel." temporary; BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ReplaceItem: Boolean; EntryNo: Integer)
    begin
        TempBETFNCompProvItemSel.Init();
        TempBETFNCompProvItemSel."Entry No." := EntryNo;
        TempBETFNCompProvItemSel."New Quantity" := 1;
        if ReplaceItem then begin
            TempBETFNCompProvItemSel."Old Item No." := BETFNComponentProvidingLn."Item No.";
            TempBETFNCompProvItemSel."Old Variant Code" := BETFNComponentProvidingLn."Variant Code";
            TempBETFNCompProvItemSel."Old Colour Code" := BETFNComponentProvidingLn.Colour;
            TempBETFNCompProvItemSel."Old Quantity" := BETFNComponentProvidingLn."Quantity Reqiured (Base)";        // Bedarf
            TempBETFNCompProvItemSel."New Quantity" := BETFNComponentProvidingLn."Quantity Reqiured (Base)";
        end;
        TempBETFNCompProvItemSel.Insert();
    end;

    local procedure AddNewCompProvidingLine(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; var TempBETFNCompProvItemSel: Record "BET FN Comp. Prov. Item Sel." temporary; var NewBETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    var
        Item: Record Item;
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
        LineNo: Integer;
    begin
        NewBETFNComponentProvidingLn.Reset();
        NewBETFNComponentProvidingLn.SetRange("Document No.", BETFNComponentProvidingLn."Document No.");
        NewBETFNComponentProvidingLn.FindLast();
        LineNo := NewBETFNComponentProvidingLn."Line No.";

        NewBETFNComponentProvidingLn.Init();
        NewBETFNComponentProvidingLn."Document No." := BETFNComponentProvidingLn."Document No.";
        NewBETFNComponentProvidingLn."Line No." := LineNo + 10000;
        NewBETFNComponentProvidingLn.Validate("Item No.", TempBETFNCompProvItemSel."New Item No.");
        NewBETFNComponentProvidingLn.Validate("Variant Code", TempBETFNCompProvItemSel."New Variant Code");
        NewBETFNComponentProvidingLn.Validate("Component Location Code", BETFNComponentProvidingLn."Component Location Code");

        Item.Get(TempBETFNCompProvItemSel."New Item No.");

        // Bestand Rohwarenlager:
        BETFNComponentProvidingHdr.Get(BETFNComponentProvidingLn."Document No.");
        UpdateInventoryForOneLine(BETFNComponentProvidingHdr, NewBETFNComponentProvidingLn, true);

        NewBETFNComponentProvidingLn.Validate("Quantity Reqiured (Base)", TempBETFNCompProvItemSel."New Quantity");
        // Bedingung, da in fkt. CheckValues genau dann damit ein Fehler erscheint
        if (NewBETFNComponentProvidingLn."Quantity to Transfer (Base)" > NewBETFNComponentProvidingLn."Inv. Qty. Comp. Loc. (Base)") and (NewBETFNComponentProvidingLn."Quantity to Transfer (Base)" <> 0) then begin
            NewBETFNComponentProvidingLn.Validate("Quantity to Provide (Base)", TempBETFNCompProvItemSel."New Quantity");
            NewBETFNComponentProvidingLn.Validate("Quantity to Transfer", TempBETFNCompProvItemSel."New Quantity");
        end;
        NewBETFNComponentProvidingLn."Qty. To Provide" := TempBETFNCompProvItemSel."New Quantity";
        NewBETFNComponentProvidingLn."Component Base Unit of Measure" := NewBETFNComponentProvidingLn."Providing Unit of Measure";
        NewBETFNComponentProvidingLn.Insert();
    end;

    internal procedure CalculateInventory(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]): Decimal
    var
        BETFNCompProvInventory: Query "BET FN Comp. Prov. Inventory";
        InventoryQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCalculateInventory(BETFNComponentProvidingLn, ItemNo, VariantCode, LotNo, LocationCode, InventoryQty, IsHandled);
        if IsHandled then
            exit(InventoryQty);

        // Berechnung Bestand Rohwarenlager:
        Clear(BETFNCompProvInventory);
        BETFNCompProvInventory.SetRange(ItemNo, ItemNo);
        BETFNCompProvInventory.SetRange(VariantCode, VariantCode);
        BETFNCompProvInventory.SetFilter(LotNoFilter, LotNo);
        BETFNCompProvInventory.SetFilter(LocationCode, LocationCode);
        BETFNCompProvInventory.Open();
        if BETFNCompProvInventory.Read() then
            InventoryQty := BETFNCompProvInventory.Quantity
        else
            InventoryQty := 0;

        exit(InventoryQty);
    end;

    local procedure CalculateQuantityToTransfer2(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]): Decimal
    var
        TransferLine: Record "Transfer Line";
        TransferQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCalculateQuantityToTransfer(BETFNComponentProvidingLn, ItemNo, VariantCode, LotNo, LocationCode, TransferQty, IsHandled);
        if IsHandled then
            exit(TransferQty);

        // Berechnung noch umzulagernde Menge:
        TransferQty := 0;
        TransferLine.Reset();
        TransferLine.SetCurrentKey("Item No.", "Variant Code", "Transfer-from Code", "Derived From Line No.", "Shipment Date");
        TransferLine.SetRange("Item No.", ItemNo);
        TransferLine.SetRange("Variant Code", VariantCode);
        //TransferLine.SetFilter("Lot No.", LotNo);     // TODO-KBS-2.0
        TransferLine.SetRange("Transfer-from Code", LocationCode);     // von Lagerort
        if not TransferLine.IsEmpty() then begin
            TransferLine.CalcSums("Outstanding Qty. (Base)");
            TransferQty := TransferLine."Outstanding Qty. (Base)";
        end;
        exit(TransferQty);
    end;

    local procedure CalculateProvidedQuantity2(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]): Decimal
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        ProvidedQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCalculateProvidedQuantity(BETFNComponentProvidingLn, ItemNo, VariantCode, LotNo, LocationCode, ProvidedQty, IsHandled);
        if IsHandled then
            exit(ProvidedQty);

        // Berechnung bereitgestellte Menge:
        ProvidedQty := 0;
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetCurrentKey("Item No.", "Variant Code", "Vendor Component Location Code");
        BETFNPurchaseComponentLine.SetRange("Item No.", ItemNo);
        BETFNPurchaseComponentLine.SetRange("Variant Code", VariantCode);
        BETFNPurchaseComponentLine.SetFilter("Lot No.", LotNo);
        BETFNPurchaseComponentLine.SetRange("Vendor Component Location Code", LocationCode);
        BETFNPurchaseComponentLine.CalcSums("Qty. Prov. not Consumed (Base)");
        ProvidedQty := BETFNPurchaseComponentLine."Qty. Prov. not Consumed (Base)";
        exit(ProvidedQty);
    end;

    local procedure CalculateQuantityInTransit2(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]): Decimal
    var
        TransferLine: Record "Transfer Line";
        TransitQty: Decimal;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCalculateQuantityInTransit(BETFNComponentProvidingLn, ItemNo, VariantCode, LotNo, LocationCode, TransitQty, IsHandled);
        if IsHandled then
            exit(TransitQty);

        // Berechnung der Menge in Transit:
        TransitQty := 0;
        TransferLine.Reset();
        TransferLine.SetCurrentKey("Item No.", "Variant Code", "Transfer-to Code", "Derived From Line No.", "Shipment Date");
        TransferLine.SetRange("Item No.", ItemNo);
        TransferLine.SetRange("Variant Code", VariantCode);
        //TransferLine.SetFilter("Lot No.", LotNo);     // TODO-KBS-2.0
        TransferLine.SetRange("Transfer-to Code", LocationCode);       // an Lagerort
        if not TransferLine.IsEmpty() then begin
            TransferLine.CalcSums("Outstanding Qty. (Base)", "Qty. in Transit (Base)");
            TransitQty := (TransferLine."Outstanding Qty. (Base)" + TransferLine."Qty. in Transit (Base)");
        end;
        exit(TransitQty);
    end;

    local procedure CalcValuesWeeklyPlan(var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    var
        TempLocation: Record Location temporary;
        BETFNComponentProvDtlLn: Record "BET FN Component Prov Dtl Ln";
    begin
        if not TempLocation.IsTemporary() then
            exit;
        TempLocation.Reset();
        TempLocation.DeleteAll();

        BETFNComponentProvidingLn."Inv.Qty. Vend. Location (Base)" := 0;
        BETFNComponentProvidingLn.Validate("Quantity Provided (Base)", 0);
        BETFNComponentProvidingLn."Qty. in Transf (Vendor) (Base)" := 0;

        // 1. alle Detailzeilen zur KBS-Zeile durchlaufen und die enthaltenen Lieferantenlagerorte ermitteln
        BETFNComponentProvDtlLn.Reset();
        BETFNComponentProvDtlLn.SetRange("Document No.", BETFNComponentProvidingLn."Document No.");
        BETFNComponentProvDtlLn.SetRange("Document Line No.", BETFNComponentProvidingLn."Line No.");
        if BETFNComponentProvDtlLn.FindSet(false) then
            repeat
                if not TempLocation.Get(BETFNComponentProvDtlLn."Vendor Component Location Code") then begin
                    TempLocation.Init();
                    TempLocation.Code := BETFNComponentProvDtlLn."Vendor Component Location Code";
                    TempLocation.Insert();
                end;
            until BETFNComponentProvDtlLn.Next() = 0;

        // 2. für jeden Lieferantenlagerort die Bestände, Bereitstellungen und Umlagerungen berechnen und aufsummieren
        TempLocation.Reset();
        if TempLocation.FindSet(false) then
            repeat
                // Bestand Produzentenlager:
                BETFNComponentProvidingLn."Inv.Qty. Vend. Location (Base)" += CalculateInventory(BETFNComponentProvidingLn,
                                                                                                  BETFNComponentProvidingLn."Item No.",
                                                                                                  BETFNComponentProvidingLn."Variant Code",
                                                                                                  BETFNComponentProvidingLn."Lot No.",
                                                                                                  TempLocation.Code);

                // bereitgestellte Menge:
                BETFNComponentProvidingLn.Validate("Quantity Provided (Base)", BETFNComponentProvidingLn."Quantity Provided (Base)" +
                                                                                                  CalculateProvidedQuantity2(BETFNComponentProvidingLn,
                                                                                                                            BETFNComponentProvidingLn."Item No.",
                                                                                                                            BETFNComponentProvidingLn."Variant Code",
                                                                                                                            BETFNComponentProvidingLn."Lot No.",
                                                                                                                            TempLocation.Code));

                // Umlagerungseingang auf Produzentenlager:
                BETFNComponentProvidingLn."Qty. in Transf (Vendor) (Base)" += CalculateQuantityInTransit2(BETFNComponentProvidingLn,
                                                                                                  BETFNComponentProvidingLn."Item No.",
                                                                                                  BETFNComponentProvidingLn."Variant Code",
                                                                                                  BETFNComponentProvidingLn."Lot No.",
                                                                                                  TempLocation.Code);
            until TempLocation.Next() = 0;
    end;




    /// <summary>
    /// GetPurchaseOrders.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    procedure GetPurchaseOrders(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr")
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        PurchaseHeader_LT: Record "Purchase Header";
        PageManagement: Codeunit "Page Management";
    begin

        Clear(PurchaseHeader_LT);

        CompProvidingDetailLine_LT.Reset();
        CompProvidingDetailLine_LT.SetCurrentKey("Purch. Comp. Document No.", "Purch. Comp. Document Type");
        CompProvidingDetailLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        CompProvidingDetailLine_LT.SetRange("Purch. Comp. Document Type", CompProvidingDetailLine_LT."Purch. Comp. Document Type"::Order);
        CompProvidingDetailLine_LT.FindSet(false);
        repeat
            CompProvidingDetailLine_LT.SetRange("Purch. Comp. Document No.", CompProvidingDetailLine_LT."Purch. Comp. Document No.");

            PurchaseHeader_LT.Get(CompProvidingDetailLine_LT."Purch. Comp. Document Type", CompProvidingDetailLine_LT."Purch. Comp. Document No.");
            PurchaseHeader_LT.Mark(true);

            CompProvidingDetailLine_LT.FindLast();
            CompProvidingDetailLine_LT.SetRange("Purch. Comp. Document No.");

        until CompProvidingDetailLine_LT.Next() = 0;

        PurchaseHeader_LT.MarkedOnly(true);

        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(PurchaseHeader_LT), PurchaseHeader_LT);
    end;

    /// <summary>
    /// CallRegisterComponentProviding.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">VAR Record "BET FN Component Providing Hdr".</param>
    /// <param name="AskConfirm_P">Boolean.</param>
    procedure CallRegisterComponentProviding(var ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr"; AskConfirm_P: Boolean)
    var
        ComponentProvidingLine_LT: Record "BET FN Component Providing Ln";
        RegisterCompProvidingMgt_LC: Codeunit "BET FN Register Component Prov";
        ConfirmManagement: Codeunit "Confirm Management";
        SomethingToRegister_L: Boolean;
        CreateTransferOrderQst: Label 'Do You really want to create a transfer order for providing document "%1"?', Comment = '%1';
        NothingToRegistrateErr: Label 'There is nothing to registrate';
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCallRegistration(ComponentProvidingHeader_PT, AskConfirm_P, IsHandled);
        if IsHandled then
            exit;

        RegisterCompProvidingMgt_LC.CheckBeforeCallRegistration(ComponentProvidingHeader_PT);

        Clear(SomethingToRegister_L);
        ComponentProvidingLine_LT.SetRange("Document No.", ComponentProvidingHeader_PT."No.");
        if ComponentProvidingLine_LT.FindSet() then
            repeat
                if (ComponentProvidingLine_LT."Quantity to Provide (Base)" <> 0) or
                   (ComponentProvidingLine_LT."Quantity to Transfer (Base)" <> 0)
                then
                    SomethingToRegister_L := true;
            until (ComponentProvidingLine_LT.Next() = 0) or SomethingToRegister_L;
        if not SomethingToRegister_L then
            Error(NothingToRegistrateErr);

        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateTransferOrderQst, ComponentProvidingHeader_PT."No."), false) then
                exit;

        Clear(RegisterCompProvidingMgt_LC);
        RegisterCompProvidingMgt_LC.Run(ComponentProvidingHeader_PT);
    end;

    /// <summary>
    /// CheckAvailableInventory.
    /// </summary>
    /// <param name="ComponentProvidingLine_PT">Record "BET FN Component Providing Ln".</param>
    /// <param name="ThrowError_P">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckAvailableInventory(ComponentProvidingLine_PT: Record "BET FN Component Providing Ln"; ThrowError_P: Boolean): Boolean
    var
        CompLocInventory_L: Decimal;
        Inventory_L: Decimal;
        QtyToTransfer_L: Decimal;
        InventoryNotAvailableErr: Label 'Inventory not available for component %1, colour %2, size run %3, size %4', Comment = '%1 %2 %3 %4';
    begin
        //### Bestand Rohwarenlager:
        Inventory_L := CalculateInventory(ComponentProvidingLine_PT,
                                           ComponentProvidingLine_PT."Item No.",
                                           ComponentProvidingLine_PT."Variant Code",
                                           ComponentProvidingLine_PT."Lot No.",
                                           ComponentProvidingLine_PT."Component Location Code");

        QtyToTransfer_L := CalculateQuantityToTransfer2(ComponentProvidingLine_PT,
                                                        ComponentProvidingLine_PT."Item No.",
                                                        ComponentProvidingLine_PT."Variant Code",
                                                        ComponentProvidingLine_PT."Lot No.",
                                                        ComponentProvidingLine_PT."Component Location Code");

        //### ausgehende Umlagerungen vom verfügbaren Bestand abziehen:
        CompLocInventory_L := Inventory_L - QtyToTransfer_L;

        //### verfügbarer Bestand zu gering? --> Fehlermeldung
        if ComponentProvidingLine_PT."Quantity to Transfer (Base)" > CompLocInventory_L then begin
            if ThrowError_P then
                Error(InventoryNotAvailableErr, ComponentProvidingLine_PT."Item No. 2", ComponentProvidingLine_PT.Colour, ComponentProvidingLine_PT."Size Run", ComponentProvidingLine_PT.Size)
            else
                exit(false);
        end else
            exit(true);
    end;

    internal procedure UpdateSingleLine(var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    begin
        // Verfügbare Menge Produzent reicht nicht:
        if BETFNComponentProvidingLn."Avail. Qty. (Vendor) (Base)" < BETFNComponentProvidingLn."Qty. To Provide" then begin
            // Bestand RWL > Bedarf: Bedarf umlagern
            if BETFNComponentProvidingLn."Inv. Qty. Comp. Loc. (Base)" >= (BETFNComponentProvidingLn."Qty. To Provide" + BETFNComponentProvidingLn."Storage Quantity") then
                BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", BETFNComponentProvidingLn."Qty. To Provide")
            else
                // sonst kompletten Bestand RWL umlagern
                BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", BETFNComponentProvidingLn."Inv. Qty. Comp. Loc. (Base)");
        end else
            // Verfügbare Menge Produzent reicht: nichts umlagern
            BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", 0);

        if BETFNComponentProvidingLn."Quantity to Transfer (Base)" < 0 then
            BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", 0);

        // Vorratsmenge immer oben drauf:
        BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", BETFNComponentProvidingLn."Quantity to Transfer (Base)" + BETFNComponentProvidingLn."Storage Quantity");
    end;

    internal procedure AddNewSingleItem(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ReplaceItem: Boolean)
    var
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
        PurchaseHeader: Record "Purchase Header";
        TempBETFNCompProvItemSel: Record "BET FN Comp. Prov. Item Sel." temporary;
        ItemVariant: Record "Item Variant";
        PurchaseLine: Record "Purchase Line";
        BETFNPurchaseComponentLine, BETFNPurchaseComponentLine2 : Record "BET FN Purchase Component Line";
        NewBETFNComponentProvidingLn: Record "BET FN Component Providing Ln";
        BETFNComponentProvDtlLn, NewBETFNComponentProvDtlLn : Record "BET FN Component Prov Dtl Ln";
        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        BETFNCompProvItemSelCard: Page "BET FN Comp.Prov.ItemSel. Card";
        LineNo: Integer;
        ToRelease: Boolean;
    begin
        BETFNComponentProvidingHdr.Get(BETFNComponentProvidingLn."Document No.");
        if not PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, BETFNComponentProvidingHdr."Purchase Order No.") then
            exit;

        InitCompProvItemSelFromCompProvLine(TempBETFNCompProvItemSel, BETFNComponentProvidingLn, ReplaceItem, 1);

        Clear(BETFNCompProvItemSelCard);
        BETFNCompProvItemSelCard.SetReplaceItem(ReplaceItem);
        BETFNCompProvItemSelCard.SetSingleRecord(TempBETFNCompProvItemSel);
        BETFNCompProvItemSelCard.RunModal();
        BETFNCompProvItemSelCard.GetRecord(TempBETFNCompProvItemSel);

        // kein Artikel ausgewählt --> Abbruch
        if (TempBETFNCompProvItemSel."New Item No." = '') then
            exit;

        // gleicher Artikel --> Ok, aber nicht gleiche Variante
        if (TempBETFNCompProvItemSel."New Item No." = TempBETFNCompProvItemSel."Old Item No.") and
            (TempBETFNCompProvItemSel."New Item No." <> '') and
            (TempBETFNCompProvItemSel."New Variant Code" = TempBETFNCompProvItemSel."Old Variant Code") then
            exit;

        // keine Variante --> Abbruch
        if not ItemVariant.Get(TempBETFNCompProvItemSel."New Item No.", TempBETFNCompProvItemSel."New Variant Code") then
            exit;

        if PurchaseHeader.Status <> PurchaseHeader.Status::Open then begin
            ReleasePurchaseDocument.Reopen(PurchaseHeader);
            ToRelease := true;
        end;

        // neue Bereitstellungszeile anlegen
        AddNewCompProvidingLine(BETFNComponentProvidingLn, TempBETFNCompProvItemSel, NewBETFNComponentProvidingLn);

        // jetzt Unterscheidung: neuer Artikel ODER Ersatzartikel (mit Storno...)
        if ReplaceItem then begin
            // Ersatzartikel:
            BETFNComponentProvidingLn.TestField("Canceled", false);

            // Detailzeilen der alten Artikelvariante durchlaufen:
            BETFNComponentProvDtlLn.Reset();
            BETFNComponentProvDtlLn.SetRange("Document No.", BETFNComponentProvidingLn."Document No.");
            BETFNComponentProvDtlLn.SetRange("Document Line No.", BETFNComponentProvidingLn."Line No.");
            if BETFNComponentProvDtlLn.FindSet(true) then begin
                repeat
                    // alte Bestellkomponentenzeile auf 0 setzen:
                    BETFNPurchaseComponentLine2.Get(BETFNComponentProvDtlLn."Purch. Comp. Document Type", BETFNComponentProvDtlLn."Purch. Comp. Document No.", BETFNComponentProvDtlLn."Purch. Comp. Document Line No.", BETFNComponentProvDtlLn."Purch. Comp. Line No.");

                    PurchaseLine.Get(BETFNComponentProvDtlLn."Purch. Comp. Document Type", BETFNComponentProvDtlLn."Purch. Comp. Document No.", BETFNComponentProvDtlLn."Purch. Comp. Document Line No.");

                    // neue Bestellkomponentenzeile erstellen:
                    BETFNPurchaseComponentLine.Reset();
                    BETFNPurchaseComponentLine.SetRange("Document Type", BETFNPurchaseComponentLine2."Document Type");
                    BETFNPurchaseComponentLine.SetRange("Document No.", BETFNPurchaseComponentLine2."Document No.");
                    BETFNPurchaseComponentLine.SetRange("Document Line No.", BETFNPurchaseComponentLine2."Document Line No.");
                    if BETFNPurchaseComponentLine.FindLast() then
                        LineNo := BETFNPurchaseComponentLine."Line No."
                    else
                        LineNo := 0;

                    BETFNPurchaseComponentLine.Init();
                    BETFNPurchaseComponentLine."Document Type" := PurchaseLine."Document Type";
                    BETFNPurchaseComponentLine."Document No." := PurchaseLine."Document No.";
                    BETFNPurchaseComponentLine."Document Line No." := PurchaseLine."Line No.";
                    BETFNPurchaseComponentLine."Line No." := LineNo + 10000;
                    BETFNPurchaseComponentMgt.InitValuesFromPurchaseLine(BETFNPurchaseComponentLine, PurchaseLine, false);
                    BETFNPurchaseComponentLine.Insert();

                    BETFNPurchaseComponentLine.Validate("Item No.", TempBETFNCompProvItemSel."New Item No.");
                    BETFNPurchaseComponentLine.Validate("Variant Code", TempBETFNCompProvItemSel."New Variant Code");
                    BETFNPurchaseComponentLine.Validate(Quantity, BETFNComponentProvDtlLn."Quantity Provided");
                    BETFNPurchaseComponentLine.Validate("Outstanding Quantity", BETFNComponentProvDtlLn."Quantity Provided");
                    BETFNPurchaseComponentLine."Manual Created" := true;

                    BETFNPurchaseComponentLine.Validate("Purchase Quantity", BETFNPurchaseComponentLine2."Purchase Quantity");
                    BETFNPurchaseComponentLine.Validate("Component Quantity", BETFNPurchaseComponentLine2."Component Quantity");
                    BETFNPurchaseComponentLine.Validate("Purchase Outstanding Qty.", BETFNPurchaseComponentLine2."Purchase Outstanding Qty.");
                    BETFNPurchaseComponentLine.Validate("In Providing Document", true);
                    BETFNPurchaseComponentLine.Modify();

                    BETFNPurchaseComponentLine2.Validate("Component Quantity", 0);
                    BETFNPurchaseComponentLine2."In Providing Document" := false;
                    BETFNPurchaseComponentLine2.Modify();

                    // und noch zur Komponentenbestellzeile eine Bereitstellungsdetailzeile anlegen:
                    NewBETFNComponentProvDtlLn.Init();
                    NewBETFNComponentProvDtlLn."Document No." := NewBETFNComponentProvidingLn."Document No.";
                    NewBETFNComponentProvDtlLn."Document Line No." := NewBETFNComponentProvidingLn."Line No.";
                    NewBETFNComponentProvDtlLn."Line No." := BETFNComponentProvDtlLn."Line No.";
                    NewBETFNComponentProvDtlLn."Purch. Comp. Document Type" := PurchaseLine."Document Type";
                    NewBETFNComponentProvDtlLn."Purch. Comp. Document No." := PurchaseLine."Document No.";
                    NewBETFNComponentProvDtlLn."Purch. Comp. Document Line No." := PurchaseLine."Line No.";
                    NewBETFNComponentProvDtlLn."Purch. Comp. Line No." := BETFNPurchaseComponentLine."Line No.";
                    NewBETFNComponentProvDtlLn."Quantity Provided" := BETFNComponentProvDtlLn."Quantity Provided";
                    NewBETFNComponentProvDtlLn.Insert();
                until BETFNComponentProvDtlLn.Next() = 0;

                // Mengen in Detailzeilen auf 0 setzen:
                BETFNComponentProvDtlLn.ModifyAll("Quantity Provided", 0);

                // noch als storniert kennzeichnen:
                BETFNComponentProvidingLn."Canceled" := true;
                BETFNComponentProvidingLn."Quantity Reqiured (Base)" := 0;
                BETFNComponentProvidingLn.Validate("Quantity Provided (Base)", 0);
                BETFNComponentProvidingLn.Validate("Quantity to Provide (Base)", 0);
                BETFNComponentProvidingLn.Validate("Qty. To Provide", 0);
                BETFNComponentProvidingLn.Validate("Quantity to Transfer (Base)", 0);
                BETFNComponentProvidingLn.Validate("Additional Prov. Qty.", 0);
                BETFNComponentProvidingLn.Modify();
            end;
        end else begin
            // neuer Artikel:

            // erste Bestellzeile finden
            PurchaseLine.Reset();
            PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
            PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
            PurchaseLine.SetRange(Type, PurchaseLine.Type::Item);
            PurchaseLine.FindFirst();

            // neue Bestellkomponentenzeile an die Bestellzeile hängen:
            BETFNPurchaseComponentLine.Reset();
            BETFNPurchaseComponentLine.SetRange("Document Type", PurchaseLine."Document Type");
            BETFNPurchaseComponentLine.SetRange("Document No.", PurchaseLine."Document No.");
            BETFNPurchaseComponentLine.SetRange("Document Line No.", PurchaseLine."Line No.");
            if BETFNPurchaseComponentLine.FindLast() then
                LineNo := BETFNPurchaseComponentLine."Line No."
            else
                LineNo := 0;

            BETFNPurchaseComponentLine.Init();
            BETFNPurchaseComponentLine."Document Type" := PurchaseLine."Document Type";
            BETFNPurchaseComponentLine."Document No." := PurchaseLine."Document No.";
            BETFNPurchaseComponentLine."Document Line No." := PurchaseLine."Line No.";
            BETFNPurchaseComponentLine."Line No." := LineNo + 10000;
            BETFNPurchaseComponentMgt.InitValuesFromPurchaseLine(BETFNPurchaseComponentLine, PurchaseLine, false);
            BETFNPurchaseComponentLine.Insert();

            BETFNPurchaseComponentLine.Validate("Item No.", TempBETFNCompProvItemSel."New Item No.");
            BETFNPurchaseComponentLine.Validate("Variant Code", TempBETFNCompProvItemSel."New Variant Code");
            BETFNPurchaseComponentLine.Validate(Quantity, TempBETFNCompProvItemSel."New Quantity");
            BETFNPurchaseComponentLine.Validate("Outstanding Quantity", TempBETFNCompProvItemSel."New Quantity");
            BETFNPurchaseComponentLine."Manual Created" := true;

            BETFNPurchaseComponentLine.Modify();

            // und noch zur Komponentenbestellzeile eine Bereitstellungsdetailzeile anlegen:
            BETFNComponentProvDtlLn.Init();
            BETFNComponentProvDtlLn."Document No." := NewBETFNComponentProvidingLn."Document No.";
            BETFNComponentProvDtlLn."Document Line No." := NewBETFNComponentProvidingLn."Line No.";
            BETFNComponentProvDtlLn."Line No." := 10000;
            BETFNComponentProvDtlLn."Purch. Comp. Document Type" := PurchaseLine."Document Type";
            BETFNComponentProvDtlLn."Purch. Comp. Document No." := PurchaseLine."Document No.";
            BETFNComponentProvDtlLn."Purch. Comp. Document Line No." := PurchaseLine."Line No.";
            BETFNComponentProvDtlLn."Purch. Comp. Line No." := BETFNPurchaseComponentLine."Line No.";
            BETFNComponentProvDtlLn."Quantity Provided" := TempBETFNCompProvItemSel."New Quantity";
            BETFNComponentProvDtlLn.Insert();
        end;
        if ToRelease then
            ReleasePurchaseDocument.Run(PurchaseHeader);
    end;

    internal procedure ShowProvidedQuantityDetails(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    var
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
        TempBETFNPurchaseComponentLine: Record "BET FN Purchase Component Line" temporary;
        PageManagement: Codeunit "Page Management";
    begin
        BETFNPurchaseComponentLine.Reset();
        BETFNPurchaseComponentLine.SetRange("Item No.", BETFNComponentProvidingLn."Item No.");
        BETFNPurchaseComponentLine.SetRange("Variant Code", BETFNComponentProvidingLn."Variant Code");
        BETFNPurchaseComponentLine.SetRange("Lot No.", BETFNComponentProvidingLn."Lot No.");
        if BETFNPurchaseComponentLine.FindSet(false) then
            repeat
                if (BETFNPurchaseComponentLine."Qty. Prov. not Consumed (Base)" > 0) or (BETFNPurchaseComponentLine."Additional Prov. Qty." > 0) then begin
                    TempBETFNPurchaseComponentLine.Init();
                    TempBETFNPurchaseComponentLine.TransferFields(BETFNPurchaseComponentLine);
                    TempBETFNPurchaseComponentLine.Insert();
                end;
            until BETFNPurchaseComponentLine.Next() = 0;
        TempBETFNPurchaseComponentLine.Reset();
        if not TempBETFNPurchaseComponentLine.IsEmpty() then
            Page.Run(PageManagement.GetDefaultLookupPageIDByVar(TempBETFNPurchaseComponentLine), TempBETFNPurchaseComponentLine);
    end;

    internal procedure ProcessAdditionalQty(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    var
        BETFNComponentProvDtlLn: Record "BET FN Component Prov Dtl Ln";
        BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line";
    begin
        // zusätzliche Bereitstellungsmengen in die Bestellkomponentenzeilen übernehmen
        if BETFNComponentProvidingLn."Additional Prov. Qty." = 0 then
            exit;

        // wohin das Delta geschrieben wird, ist egal --> erste zugehörige Detailzeile finden und auf zugehörige Bestellkomponente schreiben
        BETFNComponentProvDtlLn.Reset();
        BETFNComponentProvDtlLn.SetRange("Document No.", BETFNComponentProvidingLn."Document No.");
        BETFNComponentProvDtlLn.SetRange("Document Line No.", BETFNComponentProvidingLn."Line No.");
        if BETFNComponentProvDtlLn.FindFirst() then begin
            BETFNPurchaseComponentLine.Get(BETFNComponentProvDtlLn."Purch. Comp. Document Type",
                                      BETFNComponentProvDtlLn."Purch. Comp. Document No.",
                                      BETFNComponentProvDtlLn."Purch. Comp. Document Line No.",
                                      BETFNComponentProvDtlLn."Purch. Comp. Line No.");
            BETFNPurchaseComponentLine."Additional Prov. Qty." += BETFNComponentProvidingLn."Additional Prov. Qty.";
            BETFNPurchaseComponentLine.Modify();
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPurchComponentLine(var BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateInventoryForOneLine(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; CalcQuantity: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetFiltersOnBeforeInsertLine(var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertCompProvLine(var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertDetailLine(var BETFNComponentProvDtlLn: Record "BET FN Component Prov Dtl Ln"; BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateCompProvLinesFromPurchaseOrder(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallRegistration(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; AskConfirm: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateInventoryForOneLine(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var BETFNComponentProvidingLn: Record "BET FN Component Providing Ln")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckCompProvHeader(BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetPurchCompLineInProvidingDoc(BETFNPurchaseComponentLine: Record "BET FN Purchase Component Line"; BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateInventory(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]; var InventoryQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateQuantityToTransfer(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]; var TransferQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateProvidedQuantity(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]; var ProvidedQty: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalculateQuantityInTransit(BETFNComponentProvidingLn: Record "BET FN Component Providing Ln"; ItemNo: Code[20]; VariantCode: Code[10]; LotNo: Code[50]; LocationCode: Code[10]; var TransitQty: Decimal; var IsHandled: Boolean)
    begin
    end;
}

