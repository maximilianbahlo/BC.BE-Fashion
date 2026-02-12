/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
codeunit 5079229 "BET FN Keep In Stock Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Distribution Line Purch" = r,
                      tabledata "BET FN Keep In Stock Qties" = rmid,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Line" = r;

    /// <summary>
    /// Delete keep in stock quantities for item variant.
    /// </summary>
    /// <param name="ItemVariant_PT"></param>
    procedure DeleteKeepInStockQuantities(var ItemVariant_PT: Record "Item Variant")
    var
        KeepInStockQuantities_LT: Record "BET FN Keep In Stock Qties";
    begin
        KeepInStockQuantities_LT.Reset();
        KeepInStockQuantities_LT.SetCurrentKey("Variant Code", "Item No.");
        KeepInStockQuantities_LT.SetRange("Variant Code", ItemVariant_PT.Code);
        KeepInStockQuantities_LT.SetRange("Item No.", ItemVariant_PT."Item No.");
        if not KeepInStockQuantities_LT.IsEmpty() then
            KeepInStockQuantities_LT.DeleteAll();
    end;

    /// <summary>
    /// CreateKeepInStockQtyFromPurchOrder.
    /// </summary>
    /// <param name="PurchaseHeader_PT">VAR Record "Purchase Header".</param>
    /// <param name="DoNotDeleteExistingKeepInStockQty_P">Boolean.</param>
    procedure CreateKeepInStockQtyFromPurchOrder(var PurchaseHeader_PT: Record "Purchase Header"; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        KeepinStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        PurchaseLine_LT: Record "Purchase Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);

        if PurchaseLine_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(PurchaseLine_LT.Count(), '');
            repeat
                if not DoNotDeleteExistingKeepInStockQty_P then begin
                    KeepinStockQuantities_LT.Reset();
                    KeepinStockQuantities_LT.SetRange("Item No.", PurchaseLine_LT."No.");
                    KeepinStockQuantities_LT.SetRange("Variant Code", PurchaseLine_LT."Variant Code");
                    KeepinStockQuantities_LT.SetRange("Location Code", PurchaseLine_LT."Location Code");
                    if not KeepinStockQuantities_LT.IsEmpty() then
                        KeepinStockQuantities_LT.DeleteAll();
                end;

                if not KeepinStockQuantities_LT.Get(PurchaseLine_LT."No.", PurchaseLine_LT."Variant Code", PurchaseLine_LT."Location Code", PurchaseHeader_PT."Expected Receipt Date") then begin
                    KeepinStockQuantities_LT.Init();
                    KeepinStockQuantities_LT.Validate("Item No.", PurchaseLine_LT."No.");
                    KeepinStockQuantities_LT.Validate("Variant Code", PurchaseLine_LT."Variant Code");
                    KeepinStockQuantities_LT.Validate("Location Code", PurchaseLine_LT."Location Code");
                    KeepinStockQuantities_LT."Starting Date" := PurchaseHeader_PT."Expected Receipt Date";
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := PurchaseLine_LT.Quantity;
                    KeepinStockQuantities_LT."Source Type" := KeepinStockQuantities_LT."Source Type"::"Purchase Order";
                    KeepinStockQuantities_LT."Source No." := PurchaseHeader_PT."No.";

                    OnBeforeInsertCreateKeepInStockQtyFromPurchOrder(KeepinStockQuantities_LT, PurchaseHeader_PT, PurchaseLine_LT, DoNotDeleteExistingKeepInStockQty_P);
                    KeepinStockQuantities_LT.Insert(true);
                end else begin
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := PurchaseLine_LT.Quantity;
                    KeepinStockQuantities_LT.Modify();
                end;
                DialogMgt_LC.UpdateDialog(1);
            until PurchaseLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    /// <summary>
    /// CreateKeepInStockQtyFromSalesOrder.
    /// </summary>
    /// <param name="SalesHeader_PT">VAR Record "Sales Header".</param>
    /// <param name="DoNotDeleteExistingKeepInStockQty_P">Boolean.</param>
    procedure CreateKeepInStockQtyFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        KeepinStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        SalesLine_LT: Record "Sales Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        LocationCode_L: Code[10];
        IsHandled: Boolean;
        AnyLineCreated: Boolean;
        LocationNotAvailableLbl: Label 'Keep In Stock quantities were not created because neither a Transfer Customer location nor a Shadow Location is available.';
        SuccessLbl: Label 'Keep In Stock quantities were successfully updated.';
        FailedLbl: Label 'Keep In Stock quantities were not updated.';
    begin
        IsHandled := false;
        OnBeforeCreateKeepInStockQtyFromSalesOrder(SalesHeader_PT, DoNotDeleteExistingKeepInStockQty_P, IsHandled);
        if IsHandled then
            exit;
        if not SalesHeader_PT."BET FN Transfer Customer" and not SalesHeader_PT."BET FN Shadow Loc Customer" then begin
            Message(LocationNotAvailableLbl);
            exit;
        end;
        Clear(LocationCode_L);
        if SalesHeader_PT."BET FN Transfer Customer" then begin
            SalesHeader_PT.TestField("BET FN Transfer Cust Loc Code");
            LocationCode_L := SalesHeader_PT."BET FN Transfer Cust Loc Code";
        end;

        if SalesHeader_PT."BET FN Shadow Loc Customer" then begin
            SalesHeader_PT.TestField("BET FN Shadow Location Code");
            LocationCode_L := SalesHeader_PT."BET FN Shadow Location Code"
        end;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");


        AnyLineCreated := false;
        if SalesLine_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SalesLine_LT.Count(), '');
            repeat
                if not DoNotDeleteExistingKeepInStockQty_P then begin
                    KeepinStockQuantities_LT.Reset();
                    KeepinStockQuantities_LT.SetRange("Item No.", SalesLine_LT."No.");
                    KeepinStockQuantities_LT.SetRange("Variant Code", SalesLine_LT."Variant Code");
                    KeepinStockQuantities_LT.SetRange("Location Code", LocationCode_L);
                    if not KeepinStockQuantities_LT.IsEmpty() then
                        KeepinStockQuantities_LT.DeleteAll();
                end;
                if not KeepinStockQuantities_LT.Get(SalesLine_LT."No.", SalesLine_LT."Variant Code", LocationCode_L, SalesHeader_PT."Shipment Date") then begin
                    KeepinStockQuantities_LT.Init();
                    KeepinStockQuantities_LT.Validate("Item No.", SalesLine_LT."No.");
                    KeepinStockQuantities_LT.Validate("Variant Code", SalesLine_LT."Variant Code");
                    KeepinStockQuantities_LT.Validate("Location Code", LocationCode_L);
                    KeepinStockQuantities_LT."Starting Date" := SalesHeader_PT."Shipment Date";
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := SalesLine_LT.Quantity;
                    KeepinStockQuantities_LT."Source Type" := KeepinStockQuantities_LT."Source Type"::"Sales Order";
                    KeepinStockQuantities_LT."Source No." := SalesHeader_PT."No.";

                    OnBeforeInsertCreateKeepInStockQtyFromSalesOrder(KeepinStockQuantities_LT, SalesHeader_PT, SalesLine_LT, DoNotDeleteExistingKeepInStockQty_P);
                    KeepinStockQuantities_LT.Insert(true);
                    AnyLineCreated := true
                end else begin
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := SalesLine_LT.Quantity;
                    KeepinStockQuantities_LT.Modify();

                    AnyLineCreated := true;
                end;
                DialogMgt_LC.UpdateDialog(1);
            until SalesLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
            if AnyLineCreated then
                Message(SuccessLbl)
            else
                Message(FailedLbl);
        end;
    end;

    /// <summary>
    /// CreateKeepInStockQtyFromDistribPurchaseFromDocument.
    /// </summary>
    /// <param name="DistributionHeaderPurchase_PT">VAR Record "BET FN Distribution Hdr Purch".</param>
    /// <param name="AskQuestion_P">Boolean.</param>
    procedure CreateKeepInStockQtyFromDistribPurchaseFromDocument(var DistributionHeaderPurchase_PT: Record "BET FN Distribution Hdr Purch"; AskQuestion_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        FilterPageBuilder_LP: FilterPageBuilder;
        DoNotDeleteExistingKeepInStockQty_L: Boolean;
        StartDate_L: Date;
        CreateKeepInStockQuantitiesQst: Label 'Would you like to create the keep in stock quantities?';
        CreateStockKeepingQtyTxt: Label 'Create Stock Keeping Qty. - Entry Filters';
    begin
        if not AskQuestion_P then
            if not ConfirmManagement.GetResponse(CreateKeepInStockQuantitiesQst, true) then
                exit;

        DistributionHeaderPurchase_PT.TestField("No.");
        Clear(FilterPageBuilder_LP);
        FilterPageBuilder_LP.AddTable(CreateStockKeepingQtyTxt, Database::"BET FN Distribution Hdr Purch");
        FilterPageBuilder_LP.AddRecord(CreateStockKeepingQtyTxt, DistributionHeaderPurchase_PT);
        FilterPageBuilder_LP.AddField(CreateStockKeepingQtyTxt, DistributionHeaderPurchase_PT."Date Filter for Keep in Stock");
        FilterPageBuilder_LP.AddField(CreateStockKeepingQtyTxt, DistributionHeaderPurchase_PT."Delete ex. Keep in Stock Qty");

        if not FilterPageBuilder_LP.RunModal() then
            exit;

        DistributionHeaderPurchase_PT.SetView := FilterPageBuilder_LP.GetView(CreateStockKeepingQtyTxt);
        if not Evaluate(StartDate_L, DistributionHeaderPurchase_PT.GetFilter(DistributionHeaderPurchase_PT."Date Filter for Keep in Stock")) then
            exit;

        if DistributionHeaderPurchase_PT.GetFilter("Delete ex. Keep in Stock Qty") <> '' then
            if not Evaluate(DoNotDeleteExistingKeepInStockQty_L, DistributionHeaderPurchase_PT.GetFilter(DistributionHeaderPurchase_PT."Delete ex. Keep in Stock Qty")) then
                exit;

        // Message(DistributionHeaderPurchase_PT.GetView());
        // Message('1 ----- Beleg Nr. %1 - Datum %2 - Löschen %3',DistributionHeaderPurchase_PT."No.",StartDate_L,DoNotDeleteExistingKeepInStockQty_L);

        CreateKeepInStockQtyFromDistribPurchase(DistributionHeaderPurchase_PT, StartDate_L, not DoNotDeleteExistingKeepInStockQty_L);
    end;

    /// <summary>
    /// CreateKeepInStockQtyFromDistribPurchase.
    /// </summary>
    /// <param name="DistributionHeaderPurchase_PT">VAR Record "BET FN Distribution Hdr Purch".</param>
    /// <param name="StartDate_P">Date.</param>
    /// <param name="DoNotDeleteExistingKeepInStockQty_P">Boolean.</param>
    procedure CreateKeepInStockQtyFromDistribPurchase(var DistributionHeaderPurchase_PT: Record "BET FN Distribution Hdr Purch"; StartDate_P: Date; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        DistributionLinePurchase_LT: Record "BET FN Distribution Line Purch";
        KeepinStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Sizes_L: array[30] of Code[10];
        DecimalBuffer_L: Decimal;
        Count_L: Integer;
        i_L: Integer;
    begin
        DistributionHeaderPurchase_PT.TestField("No.");

        DistributionLinePurchase_LT.Reset();
        DistributionLinePurchase_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", "Line No.");
        DistributionLinePurchase_LT.SetRange("Allocation Type", DistributionHeaderPurchase_PT."Allocation Type");
        DistributionLinePurchase_LT.SetRange("Distribution No.", DistributionHeaderPurchase_PT."No.");
        DistributionLinePurchase_LT.SetRange("Line Type", DistributionLinePurchase_LT."Line Type"::Branch);

        if DistributionLinePurchase_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(DistributionLinePurchase_LT.Count(), '');
            repeat
                Count_L := 0;
                GetSizesFromDistribPurchase(DistributionHeaderPurchase_PT, Sizes_L);
                RecRef_L.GetTable(DistributionLinePurchase_LT);

                for i_L := DistributionLinePurchase_LT.FieldNo(DistributionLinePurchase_LT."Field 1") to
                            DistributionLinePurchase_LT.FieldNo(DistributionLinePurchase_LT."Field 30") do begin
                    Count_L := Count_L + 1;
                    Item_LT.Get(DistributionLinePurchase_LT."Item No.");
                    if Item_LT."BET FN Ident Nos Type Enum" = Item_LT."BET FN Ident Nos Type Enum"::Default then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", Code);
                        ItemVariant_LT.SetRange("Item No.", DistributionLinePurchase_LT."Item No.");
                        ItemVariant_LT.SetRange(Code, Sizes_L[Count_L]);
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                        ItemVariant_LT.SetRange("Item No.", DistributionLinePurchase_LT."Item No.");
                        ItemVariant_LT.SetRange("BET FN Size Run", DistributionLinePurchase_LT."Size Run");
                        ItemVariant_LT.SetRange("BET FN Size", Sizes_L[Count_L]);
                        ItemVariant_LT.SetRange("BET FN Colour", DistributionLinePurchase_LT.Colour);
                    end;
                    if ItemVariant_LT.FindFirst() then begin
                        DecimalBuffer_L := 0;
                        FieldRef_L := RecRef_L.Field(DistributionLinePurchase_LT.FieldNo("Field 1") + Count_L - 1);

                        if (Evaluate(DecimalBuffer_L, Format(FieldRef_L.Value())) and (DecimalBuffer_L <> 0)) then begin
                            if not DoNotDeleteExistingKeepInStockQty_P then begin
                                KeepinStockQuantities_LT.Reset();
                                KeepinStockQuantities_LT.SetRange("Item No.", ItemVariant_LT."Item No.");
                                KeepinStockQuantities_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                                KeepinStockQuantities_LT.SetRange("Location Code", DistributionLinePurchase_LT."Location Code");
                                if not KeepinStockQuantities_LT.IsEmpty() then;
                                KeepinStockQuantities_LT.DeleteAll();
                            end;

                            if not KeepinStockQuantities_LT.Get(ItemVariant_LT."Item No.", ItemVariant_LT.Code, DistributionLinePurchase_LT."Location Code", StartDate_P) then begin
                                KeepinStockQuantities_LT.Init();
                                KeepinStockQuantities_LT."Item No." := ItemVariant_LT."Item No.";
                                KeepinStockQuantities_LT."Variant Code" := ItemVariant_LT.Code;
                                KeepinStockQuantities_LT."Location Code" := DistributionLinePurchase_LT."Location Code";
                                KeepinStockQuantities_LT."Starting Date" := StartDate_P;
                                KeepinStockQuantities_LT."Source Type" := KeepinStockQuantities_LT."Source Type"::"Purchase Distribution";
                                KeepinStockQuantities_LT."Source No." := DistributionHeaderPurchase_PT."No.";

                                OnBeforeInsertCreateKeepInStockQtyFromDistribPurchase(KeepinStockQuantities_LT, DistributionHeaderPurchase_PT, DistributionLinePurchase_LT, StartDate_P);
                                KeepinStockQuantities_LT.Insert(true);
                            end;

                            KeepinStockQuantities_LT."Keep in Stock Quantity" := DecimalBuffer_L;
                            KeepinStockQuantities_LT.Modify();
                        end;
                    end;
                    DialogMgt_LC.UpdateDialog(1);
                end;
            until DistributionLinePurchase_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    /// <summary>
    /// GetSizesFromDistribPurchase.
    /// </summary>
    /// <param name="DistributionHeaderPurchase_PT">VAR Record "BET FN Distribution Hdr Purch".</param>
    /// <param name="Sizes_P">VAR array[30] of Code[10].</param>
    procedure GetSizesFromDistribPurchase(var DistributionHeaderPurchase_PT: Record "BET FN Distribution Hdr Purch"; var Sizes_P: array[30] of Code[10])
    var
        DistributionLinePurchase_LT: Record "BET FN Distribution Line Purch";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Count_L: Integer;
        i_L: Integer;
    begin
        DistributionLinePurchase_LT.Reset();
        DistributionLinePurchase_LT.SetCurrentKey("Allocation Type", "Distribution No.", "Line Type", "Line No.");
        DistributionLinePurchase_LT.SetRange("Allocation Type", DistributionHeaderPurchase_PT."Allocation Type");
        DistributionLinePurchase_LT.SetRange("Distribution No.", DistributionHeaderPurchase_PT."No.");
        DistributionLinePurchase_LT.SetRange("Line Type", DistributionLinePurchase_LT."Line Type"::Size);
        DistributionLinePurchase_LT.FindFirst();
        RecRef_L.GetTable(DistributionLinePurchase_LT);

        for i_L := DistributionLinePurchase_LT.FieldNo(DistributionLinePurchase_LT."Field 1") to
                  DistributionLinePurchase_LT.FieldNo(DistributionLinePurchase_LT."Field 30") do begin
            Count_L := Count_L + 1;
            FieldRef_L := RecRef_L.Field(DistributionLinePurchase_LT.FieldNo("Field 1") + Count_L - 1);
            Sizes_P[Count_L] := Format(FieldRef_L.Value());
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCreateKeepInStockQtyFromPurchOrder(var BETFNKeepinStockQties: Record "BET FN Keep In Stock Qties"; PurchaseHeader: Record "Purchase Header"; PurchaseLine: Record "Purchase Line"; DoNotDeleteExistingKeepInStockQty: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCreateKeepInStockQtyFromSalesOrder(var BETFNKeepinStockQties: Record "BET FN Keep In Stock Qties"; SalesHeader: Record "Sales Header"; SalesLine: Record "Sales Line"; DoNotDeleteExistingKeepInStockQty: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCreateKeepInStockQtyFromDistribPurchase(var BETFNKeepinStockQties: Record "BET FN Keep In Stock Qties"; var BETFNDistributionHdrPurchase: Record "BET FN Distribution Hdr Purch"; BETFNDistributionLinePurchase: Record "BET FN Distribution Line Purch"; StartDate: Date)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateKeepInStockQtyFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; DoNotDeleteExistingKeepInStockQty_P: Boolean; var IsHandled: Boolean)
    begin
    end;
}
