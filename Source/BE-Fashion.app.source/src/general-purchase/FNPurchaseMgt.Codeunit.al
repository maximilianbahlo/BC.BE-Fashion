codeunit 5407684 "FN Purchase Mgt."
{
    //  Fashion BEDAV YB 28.11.16 Sollmengen aus einer Bestellung/einem VK-Auftrag/einem Verteiler erstellen (Ticket N.750)


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateWhsReceiptFromPurchOrder(PurchaseHeader_PT: Record "Purchase Header"; AskConfirm_P: Boolean)
    var
        PurchaseLine_LT: Record "Purchase Line";
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseRequest_LT: Record "Warehouse Request";
        Location_LT: Record Location;
        GetSourceDocuments_LR: Report "Get Source Documents";
        WarehouseReceipt_LP: Page "Warehouse Receipt";
        WhsReceiptCreated_L: Boolean;
        CreateWHSReceiptForOrderQst: Label 'Would you like to create a whs. receipt for order %1?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled from User.';
        CouldNotCreateWHSReceiptDocumentMsg: Label 'It was not possible to create a whse. receipt document.';
    begin
        if AskConfirm_P then
            if not Confirm(StrSubstNo(CreateWHSReceiptForOrderQst, PurchaseHeader_PT."No.")) then
                Error(CancelledByUserErr);

        PurchaseHeader_PT.TestField("Document Type", PurchaseHeader_PT."Document Type"::Order);
        PurchaseHeader_PT.TestField(Status, PurchaseHeader_PT.Status::Released);

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if PurchaseLine_LT.FindSet() then
            repeat
                PurchaseLine_LT.CalcFields("Advertised Quantity");
                if PurchaseLine_LT."Outstanding Quantity" - PurchaseLine_LT."Advertised Quantity" > 0 then begin
                    WarehouseReceiptHeader_LT.Init();
                    WarehouseReceiptHeader_LT.Validate("Location Code", PurchaseLine_LT."Location Code");
                    WarehouseReceiptHeader_LT.Validate("Vendor No.", PurchaseHeader_PT."Buy-from Vendor No.");

                    if PurchaseHeader_PT."Currency Code" <> '' then
                        WarehouseReceiptHeader_LT.Validate("Currency Code", PurchaseHeader_PT."Currency Code");
                    WarehouseReceiptHeader_LT.Validate("Shipping Agent Code", PurchaseHeader_PT."Shipping Agent Code");

                    Location_LT.Get(PurchaseLine_LT."Location Code");
                    WarehouseReceiptHeader_LT.Validate("Create Advice", Location_LT."Advice Location");
                    WarehouseReceiptHeader_LT.Insert(true);

                    WarehouseRequest_LT.Get(WarehouseRequest_LT.Type::Inbound,
                                            WarehouseReceiptHeader_LT."Location Code",
                                            Database::"Purchase Line",
                                            1,
                                            PurchaseLine_LT."Document No.");
                    WarehouseRequest_LT.SetRecFilter();
                    Clear(GetSourceDocuments_LR);
                    GetSourceDocuments_LR.SetSuppressCommit(true);
                    GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
                    GetSourceDocuments_LR.UseRequestPage(false);
                    GetSourceDocuments_LR.SetTableView(WarehouseRequest_LT);
                    GetSourceDocuments_LR.RunModal();

                    WhsReceiptCreated_L := true;
                end;
            until (PurchaseLine_LT.Next() = 0) or WhsReceiptCreated_L;

        if not WhsReceiptCreated_L then
            Message(CouldNotCreateWHSReceiptDocumentMsg)
        else begin
            Clear(WarehouseReceipt_LP);
            WarehouseReceipt_LP.SetRecord(WarehouseReceiptHeader_LT);
            WarehouseReceipt_LP.Run();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateWhsReceiptFromAdviceOrder(AdviceHeader_PT: Record "Advice Header"; AskConfirm_P: Boolean)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        AdviceLine_LT: Record "Advice Line";
        GetSourceDocuments_LR: Report "Get Source Documents";
        WarehouseReceipt_LP: Page "Warehouse Receipt";
        WhsReceiptCreated_L: Boolean;
        CouldNotCreateWHSReceiptDocumentMsg: Label 'It was not possible to create a whse. receipt document.';
        CreateWHSReceiptForAdviceQst: Label 'Would you like to create a whs. receipt for Advice %1?', Comment = '%1';
        CancelledByUserErr: Label 'Canceled from User.';
    begin
        if AskConfirm_P then
            if not Confirm(StrSubstNo(CreateWHSReceiptForAdviceQst, AdviceHeader_PT."No.")) then
                Error(CancelledByUserErr);

        AdviceLine_LT.Reset();
        AdviceLine_LT.SetRange("Document No.", AdviceHeader_PT."No.");
        AdviceLine_LT.SetFilter("Outstanding Quantity", '>%1', 0);
        if AdviceLine_LT.FindSet() then
            repeat
                if AdviceLine_LT."Outstanding Quantity" > 0 then begin
                    WarehouseReceiptHeader_LT.Init();
                    WarehouseReceiptHeader_LT.Validate("Location Code", AdviceLine_LT."Target Location Code");
                    WarehouseReceiptHeader_LT.Validate("Vendor No.", AdviceHeader_PT."Buy-from Vendor No.");

                    if AdviceHeader_PT."Currency Code" <> '' then
                        WarehouseReceiptHeader_LT.Validate("Currency Code", AdviceHeader_PT."Currency Code");

                    //WarehouseReceiptHeader_LT.VALIDATE("Shipping Agent Code",);
                    WarehouseReceiptHeader_LT."Create Advice" := false;

                    WarehouseReceiptHeader_LT."Vendor Shipment No." := AdviceHeader_PT."Vendor Shipment No.";
                    WarehouseReceiptHeader_LT."Vendor Invoice No." := AdviceHeader_PT."Vendor Invoice No.";

                    WarehouseReceiptHeader_LT.Insert(true);

                    WarehouseRequest_LT.Get(WarehouseRequest_LT.Type::Inbound,
                                            WarehouseReceiptHeader_LT."Location Code",
                                            Database::"Advice Line",
                                            0,
                                            AdviceLine_LT."Document No.");
                    WarehouseRequest_LT.SetRecFilter();
                    Clear(GetSourceDocuments_LR);
                    GetSourceDocuments_LR.SetSuppressCommit(true);
                    GetSourceDocuments_LR.SetOneCreatedReceiptHeader(WarehouseReceiptHeader_LT);
                    GetSourceDocuments_LR.UseRequestPage(false);
                    GetSourceDocuments_LR.SetTableView(WarehouseRequest_LT);
                    GetSourceDocuments_LR.RunModal();

                    WhsReceiptCreated_L := true;
                end;
            until (AdviceLine_LT.Next() = 0) or WhsReceiptCreated_L;

        if not WhsReceiptCreated_L then
            Message(CouldNotCreateWHSReceiptDocumentMsg)
        else begin
            //Menge akt. Lieferung zurück setzen
            WarehouseReceiptLine_LT.Reset();
            WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_LT."No.");
            WarehouseReceiptLine_LT.DeleteQtyToReceive(WarehouseReceiptLine_LT);

            Clear(WarehouseReceipt_LP);
            WarehouseReceipt_LP.SetRecord(WarehouseReceiptHeader_LT);
            WarehouseReceipt_LP.Run();
        end;
    end;

    [Scope('OnPrem')]
    procedure AddPurchLineToWhsReceipt(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; WarehouseReceiptLine_PT: Record "Warehouse Receipt Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLine_LTT: Record "Purchase Line" temporary;
        PurchaseHeader_LT: Record "Purchase Header";
        ReleasePurchaseDocument_LC: Codeunit "Release Purchase Document";
        WhseCreateSrcDoc_LC: Codeunit "Whse.-Create Source Document";
        NoOrderlineSelectedErr: Label 'No orderline selected.';
    begin
        // in WE Bestellzeile ohne Restmenge einfügen...
        WarehouseReceiptLine_PT.TestField("Source Type", 39);
        WarehouseReceiptLine_PT.TestField("Source No.");

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        PurchaseLine_LT.SetRange("Document No.", WarehouseReceiptLine_PT."Source No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("Outstanding Quantity", 0);

        if Page.RunModal(0, PurchaseLine_LT) = Action::LookupOK then begin
            PurchaseHeader_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.");
            ReleasePurchaseDocument_LC.Reopen(PurchaseHeader_LT);
            PurchaseLine_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");

            PurchaseLine_LTT := PurchaseLine_LT;

            PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity + 1);

            if PurchaseLine_LT."Direct Unit Cost" <> PurchaseLine_LTT."Direct Unit Cost" then
                PurchaseLine_LT.Validate("Direct Unit Cost", PurchaseLine_LTT."Direct Unit Cost");

            if PurchaseLine_LT."Line Discount %" <> PurchaseLine_LTT."Line Discount %" then
                PurchaseLine_LT.Validate("Line Discount %", PurchaseLine_LTT."Line Discount %");

            PurchaseLine_LT.Modify();

            ReleasePurchaseDocument_LC.Run(PurchaseHeader_LT);
            PurchaseLine_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");

            //Bestellzeile in WE übernehmen
            WhseCreateSrcDoc_LC.PurchLine2ReceiptLine(WarehouseReceiptHeader_PT, PurchaseLine_LT);

        end else
            Error(NoOrderlineSelectedErr);

        // Fashion BEDAV YB 28.11.16  ...
    end;

    [Scope('OnPrem')]
    procedure CreateKeepInStockQtyFromPurchOrder(var PurchaseHeader_PT: Record "Purchase Header"; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        PurchaseLine_LT: Record "Purchase Line";
        KeepinStockQuantities_LT: Record "Keep in Stock Quantities";
        DialogMgt_LC: Codeunit "Dialog Mgt.";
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

    [Scope('OnPrem')]
    procedure CreateKeepInStockQtyFromSalesOrder(var SalesHeader_PT: Record "Sales Header"; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        SalesLine_LT: Record "Sales Line";
        KeepinStockQuantities_LT: Record "Keep in Stock Quantities";
        Customer_LT: Record Customer;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
    begin
        Customer_LT.Get(SalesHeader_PT."Sell-to Customer No.");
        Customer_LT.TestField(Customer_LT."Transfer Customer", true);
        Customer_LT.TestField(Customer_LT."Transfer Cust. Location Code");

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");

        if SalesLine_LT.FindSet() then begin
            DialogMgt_LC.OpenDialog(SalesLine_LT.Count(), '');
            repeat
                if not DoNotDeleteExistingKeepInStockQty_P then begin
                    KeepinStockQuantities_LT.Reset();
                    KeepinStockQuantities_LT.SetRange("Item No.", SalesLine_LT."No.");
                    KeepinStockQuantities_LT.SetRange("Variant Code", SalesLine_LT."Variant Code");
                    KeepinStockQuantities_LT.SetRange("Location Code", SalesLine_LT."Location Code");
                    if not KeepinStockQuantities_LT.IsEmpty() then
                        KeepinStockQuantities_LT.DeleteAll();
                end;
                if not KeepinStockQuantities_LT.Get(SalesLine_LT."No.", SalesLine_LT."Variant Code", Customer_LT."Transfer Cust. Location Code", SalesHeader_PT."Shipment Date") then begin
                    KeepinStockQuantities_LT.Init();
                    KeepinStockQuantities_LT.Validate("Item No.", SalesLine_LT."No.");
                    KeepinStockQuantities_LT.Validate("Variant Code", SalesLine_LT."Variant Code");
                    KeepinStockQuantities_LT.Validate("Location Code", Customer_LT."Transfer Cust. Location Code");
                    KeepinStockQuantities_LT."Starting Date" := SalesHeader_PT."Shipment Date";
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := SalesLine_LT.Quantity;
                    KeepinStockQuantities_LT.Insert(true)
                end else begin
                    KeepinStockQuantities_LT."Keep in Stock Quantity" := SalesLine_LT.Quantity;
                    KeepinStockQuantities_LT.Modify();
                end;
                DialogMgt_LC.UpdateDialog(1);
            until SalesLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateKeepInStockQtyFromDistribPurchaseFromDocument(var DistributionHeaderPurchase_PT: Record "Distribution Header Purchase"; AskQuestion_P: Boolean)
    var
        FilterPageBuilder_LP: FilterPageBuilder;
        StartDate_L: Date;
        DoNotDeleteExistingKeepInStockQty_L: Boolean;
        CreateKeepInStockQuantitiesQst: Label 'Would you like to create the keep in stock quantities?';
        CreateStockKeepingQtyTxt: Label 'Create Stock Keeping Qty. - Entry Filters';
    begin
        if not AskQuestion_P then
            if not Confirm(CreateKeepInStockQuantitiesQst, true) then
                exit;

        DistributionHeaderPurchase_PT.TestField("No.");
        Clear(FilterPageBuilder_LP);
        FilterPageBuilder_LP.AddTable(CreateStockKeepingQtyTxt, Database::"Distribution Header Purchase");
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

        // MESSAGE(DistributionHeaderPurchase_PT.GETVIEW);
        // MESSAGE('1 ----- Beleg Nr. %1 - Datum %2 - Löschen %3',DistributionHeaderPurchase_PT."No.",StartDate_L,DoNotDeleteExistingKeepInStockQty_L);

        CreateKeepInStockQtyFromDistribPurchase(DistributionHeaderPurchase_PT, StartDate_L, not DoNotDeleteExistingKeepInStockQty_L);
    end;

    [Scope('OnPrem')]
    procedure CreateKeepInStockQtyFromDistribPurchase(var DistributionHeaderPurchase_PT: Record "Distribution Header Purchase"; StartDate_P: Date; DoNotDeleteExistingKeepInStockQty_P: Boolean)
    var
        DistributionLinePurchase_LT: Record "Distribution Line Purchase";
        KeepinStockQuantities_LT: Record "Keep in Stock Quantities";
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Sizes_L: array[30] of Code[10];
        i_L: Integer;
        Count_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        DistributionHeaderPurchase_PT.TestField(DistributionHeaderPurchase_PT."Allocation Type", DistributionHeaderPurchase_PT."Allocation Type"::Inventory);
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
                    if Item_LT."Ident Numbers Type" = Item_LT."Ident Numbers Type"::Default then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", Code);
                        ItemVariant_LT.SetRange("Item No.", DistributionLinePurchase_LT."Item No.");
                        ItemVariant_LT.SetRange(Code, Sizes_L[Count_L]);
                    end else begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
                        ItemVariant_LT.SetRange("Item No.", DistributionLinePurchase_LT."Item No.");
                        ItemVariant_LT.SetRange("Size Run", DistributionLinePurchase_LT."Size Run");
                        ItemVariant_LT.SetRange(Size, Sizes_L[Count_L]);
                        ItemVariant_LT.SetRange(Colour, DistributionLinePurchase_LT.Colour);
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

    [Scope('OnPrem')]
    procedure GetSizesFromDistribPurchase(var DistributionHeaderPurchase_PT: Record "Distribution Header Purchase"; var Sizes_P: array[30] of Code[10])
    var
        DistributionLinePurchase_LT: Record "Distribution Line Purchase";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        i_L: Integer;
        Count_L: Integer;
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


        // ... Fashion BEDAV YB 28.11.16
    end;
}

