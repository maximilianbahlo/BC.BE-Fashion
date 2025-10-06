/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
codeunit 5407731 "BET FN Component Providing Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Component Prov Dtl Ln" = ri,
                      tabledata "BET FN Component Providing Ln" = rmi,
                      tabledata "BET FN Purchase Component Line" = rmd,
                      tabledata "Item" = r,
                      tabledata "Purchase Header" = r,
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
                ComponentProvidingHeader_PT.TestField("Vendor No.");
                ComponentProvidingHeader_PT.TestField("Providing Registered", false);
            end;
            PurchaseComponentLine_LT.Reset();
            PurchaseComponentLine_LT.SetCurrentKey("Vendor Component Location Code", "In Providing Document");
            PurchaseComponentLine_LT.FilterGroup(2);
            PurchaseComponentLine_LT.SetRange("Vendor Component Location Code", ComponentProvidingHeader_PT."Vendor Component Location Code");
            PurchaseComponentLine_LT.SetRange("In Providing Document", false);
            PurchaseComponentLine_LT.SetFilter("Outstanding Quantity (Base)", '<>%1', 0);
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
                    CompProvidingDetailLine_LT."Quantity Provided" := PurchaseComponentLine_LT."Outstanding Quantity";    //hier nicht mit Basis rechnen!

                    OnBeforeInsertDetailLine(CompProvidingDetailLine_LT, ComponentProvidingLine_LT, PurchaseComponentLine_LT);

                    CompProvidingDetailLine_LT.Insert();

                    //damit eine Komponentenzeile nicht mehrfach in einem Beistellungsbeleg landen kann
                    IsHandled := false;
                    OnBeforeSetPurchCompLineInProvidingDoc(PurchaseComponentLine_LT, ComponentProvidingHeader_PT, IsHandled);
                    if not IsHandled then begin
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
        ComponentProvidingHeader_PT.TestField("Vendor Component Location Code");

        //### Bestand Rohwarenlager:
        Inventory_L := CalculateInventory(ComponentProvidingLine_PT."Item No.",
                                           ComponentProvidingLine_PT."Variant Code",
                                           ComponentProvidingLine_PT."Component Location Code");

        QtyToTransfer_L := CalculateQuantityToTransfer(ComponentProvidingLine_PT."Item No.",
                                                        ComponentProvidingLine_PT."Variant Code",
                                                        ComponentProvidingLine_PT."Component Location Code");

        ComponentProvidingLine_PT."Inv. Qty. Comp. Loc. (Base)" := Inventory_L - QtyToTransfer_L;

        //### Bestand Produzentenlager:
        ComponentProvidingLine_PT."Inv.Qty. Vend. Location (Base)" := CalculateInventory(ComponentProvidingLine_PT."Item No.",
                                                                                          ComponentProvidingLine_PT."Variant Code",
                                                                                          ComponentProvidingHeader_PT."Vendor Component Location Code");

        //### bereitgestellte Menge:
        ComponentProvidingLine_PT.Validate("Quantity Provided (Base)", CalculateProvidedQuantity(ComponentProvidingLine_PT."Item No.",
                                                                                                 ComponentProvidingLine_PT."Variant Code",
                                                                                                 ComponentProvidingHeader_PT."Vendor Component Location Code"));

        //### Umlagerungseingang auf Produzentenlager:
        ComponentProvidingLine_PT."Qty. in Transf (Vendor) (Base)" := CalculateQuantityInTransit(ComponentProvidingLine_PT."Item No.",
                                                                                                  ComponentProvidingLine_PT."Variant Code",
                                                                                                  ComponentProvidingHeader_PT."Vendor Component Location Code");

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

        OnAfterUpdateInventoryForOneLine(ComponentProvidingHeader_PT, ComponentProvidingLine_PT);
    end;

    local procedure CalculateInventory(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        Item_LT: Record Item;
        InventoryperLocation_LQ: Query "BET FN Inventory Per Location";
        InventoryQty_L: Decimal;
    begin
        //### Berechnung Bestand Rohwarenlager:
        Clear(InventoryperLocation_LQ);
        // statt:
        // InventoryPerLocation_LQ.SetRange(ItemNo_Filter,ItemNo_P);
        // InventoryPerLocation_LQ.SetRange(Variant_Filter,Variant_P);
        // InventoryPerLocation_LQ.SetFilter(Location_Filter,LocationFilter_P);
        InventoryperLocation_LQ.SetRange(ItemNo, ItemNo_P);
        InventoryperLocation_LQ.SetRange(VariantCode, VariantCode_P);
        InventoryperLocation_LQ.SetFilter(LocationCode, LocationCode_P);
        InventoryperLocation_LQ.SetRange(Type, Item_LT.Type::Inventory);
        InventoryperLocation_LQ.Open();
        if InventoryperLocation_LQ.Read() then
            InventoryQty_L := InventoryperLocation_LQ.InventoryQty_Sum
        else
            InventoryQty_L := 0;

        exit(InventoryQty_L);
    end;

    local procedure CalculateQuantityToTransfer(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        //### Berechnung noch umzulagernde Menge:
        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.", "Variant Code", "Transfer-from Code", "Derived From Line No.", "Shipment Date");
        TransferLine_LT.SetRange("Item No.", ItemNo_P);
        TransferLine_LT.SetRange("Variant Code", VariantCode_P);
        TransferLine_LT.SetRange("Transfer-from Code", LocationCode_P);     //### von Lagerort
        if not TransferLine_LT.IsEmpty() then begin
            TransferLine_LT.CalcSums("Outstanding Qty. (Base)");
            exit(TransferLine_LT."Outstanding Qty. (Base)");
        end else
            exit(0);
    end;

    local procedure CalculateProvidedQuantity(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocCode_P: Code[20]): Decimal
    var
        PurchaseComponentLine_LT: Record "BET FN Purchase Component Line";
    begin
        //### Berechnung bereitgestellte Menge:
        PurchaseComponentLine_LT.Reset();
        PurchaseComponentLine_LT.SetCurrentKey("Item No.", "Variant Code", "Vendor Component Location Code");
        PurchaseComponentLine_LT.SetRange("Item No.", ItemNo_P);
        PurchaseComponentLine_LT.SetRange("Variant Code", VariantCode_P);
        PurchaseComponentLine_LT.SetRange("Vendor Component Location Code", LocCode_P);
        PurchaseComponentLine_LT.CalcSums("Qty. Prov. not Consumed (Base)");
        exit(PurchaseComponentLine_LT."Qty. Prov. not Consumed (Base)");
    end;

    local procedure CalculateQuantityInTransit(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        TransferLine_LT: Record "Transfer Line";
    begin
        //### Berechnung der Menge in Transit:
        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Item No.", "Variant Code", "Transfer-to Code", "Derived From Line No.", "Shipment Date");
        TransferLine_LT.SetRange("Item No.", ItemNo_P);
        TransferLine_LT.SetRange("Variant Code", VariantCode_P);
        TransferLine_LT.SetRange("Transfer-to Code", LocationCode_P);       //### an Lagerort
        if not TransferLine_LT.IsEmpty() then begin
            TransferLine_LT.CalcSums("Outstanding Qty. (Base)", "Qty. in Transit (Base)");
            exit(TransferLine_LT."Outstanding Qty. (Base)" + TransferLine_LT."Qty. in Transit (Base)");
        end else
            exit(0);
    end;

    /// <summary>
    /// GetPurchaseOrders.
    /// </summary>
    /// <param name="ComponentProvidingHeader_PT">Record "BET FN Component Providing Hdr".</param>
    procedure GetPurchaseOrders(ComponentProvidingHeader_PT: Record "BET FN Component Providing Hdr")
    var
        CompProvidingDetailLine_LT: Record "BET FN Component Prov Dtl Ln";
        PurchaseHeader_LT: Record "Purchase Header";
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

        Page.RunModal(0, PurchaseHeader_LT);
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
        Inventory_L := CalculateInventory(ComponentProvidingLine_PT."Item No.",
                                          ComponentProvidingLine_PT."Variant Code",
                                          ComponentProvidingLine_PT."Component Location Code");

        QtyToTransfer_L := CalculateQuantityToTransfer(ComponentProvidingLine_PT."Item No.",
                                                       ComponentProvidingLine_PT."Variant Code",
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
}

