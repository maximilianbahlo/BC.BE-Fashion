/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
codeunit 5407684 "BET FN Fashion Purchase Mgt"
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
        if PurchaseLine_LT.FindSet() then begin
            repeat
                PurchaseLine_LT.CalcFields("BET FN Advertised Quantity");
                if PurchaseLine_LT."Outstanding Quantity" - PurchaseLine_LT."BET FN Advertised Quantity" > 0 then begin
                    WarehouseReceiptHeader_LT.Init();
                    WarehouseReceiptHeader_LT.Validate("Location Code", PurchaseLine_LT."Location Code");
                    WarehouseReceiptHeader_LT.Validate("BET FN Vendor No", PurchaseHeader_PT."Buy-from Vendor No.");

                    if PurchaseHeader_PT."Currency Code" <> '' then
                        WarehouseReceiptHeader_LT.Validate("BET FN Currency Code", PurchaseHeader_PT."Currency Code");
                    WarehouseReceiptHeader_LT.Validate("BET FN Shipping Agent Code", PurchaseHeader_PT."BET FN Shipping Agent Code");

                    Location_LT.Get(PurchaseLine_LT."Location Code");
                    WarehouseReceiptHeader_LT.Validate("BET FN Create Advice", Location_LT."BET FN Advice Location");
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
        end;

        if not WhsReceiptCreated_L then begin
            Message(CouldNotCreateWHSReceiptDocumentMsg);
        end else begin
            Clear(WarehouseReceipt_LP);
            WarehouseReceipt_LP.SetRecord(WarehouseReceiptHeader_LT);
            WarehouseReceipt_LP.Run();
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateWhsReceiptFromAdviceOrder(AdviceHeader_PT: Record "BET FN Advice Header"; AskConfirm_P: Boolean)
    var
        WarehouseReceiptHeader_LT: Record "Warehouse Receipt Header";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        WarehouseRequest_LT: Record "Warehouse Request";
        AdviceLine_LT: Record "BET FN Advice Line";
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
        if AdviceLine_LT.FindSet() then begin
            repeat
                if AdviceLine_LT."Outstanding Quantity" > 0 then begin
                    WarehouseReceiptHeader_LT.Init();
                    WarehouseReceiptHeader_LT.Validate("Location Code", AdviceLine_LT."Target Location Code");
                    WarehouseReceiptHeader_LT.Validate("BET FN Vendor No", AdviceHeader_PT."Buy-from Vendor No.");

                    if AdviceHeader_PT."Currency Code" <> '' then
                        WarehouseReceiptHeader_LT.Validate("BET FN Currency Code", AdviceHeader_PT."Currency Code");

                    //WarehouseReceiptHeader_LT.Validate("Shipping Agent Code",);
                    WarehouseReceiptHeader_LT."BET FN Create Advice" := false;

                    WarehouseReceiptHeader_LT."Vendor Shipment No." := AdviceHeader_PT."Vendor Shipment No.";
                    WarehouseReceiptHeader_LT."BET FN Vendor Invoice No" := AdviceHeader_PT."Vendor Invoice No.";

                    WarehouseReceiptHeader_LT.Insert(true);

                    WarehouseRequest_LT.Get(WarehouseRequest_LT.Type::Inbound,
                                            WarehouseReceiptHeader_LT."Location Code",
                                            Database::"BET FN Advice Line",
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
        end;

        if not WhsReceiptCreated_L then begin
            Message(CouldNotCreateWHSReceiptDocumentMsg);
        end else begin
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
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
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

            TempPurchaseLine_LTT := PurchaseLine_LT;

            PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT.Quantity + 1);

            if PurchaseLine_LT."Direct Unit Cost" <> TempPurchaseLine_LTT."Direct Unit Cost" then
                PurchaseLine_LT.Validate("Direct Unit Cost", TempPurchaseLine_LTT."Direct Unit Cost");

            if PurchaseLine_LT."Line Discount %" <> TempPurchaseLine_LTT."Line Discount %" then
                PurchaseLine_LT.Validate("Line Discount %", TempPurchaseLine_LTT."Line Discount %");

            PurchaseLine_LT.Modify();

            ReleasePurchaseDocument_LC.Run(PurchaseHeader_LT);
            PurchaseLine_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");

            //Bestellzeile in WE übernehmen
            WhseCreateSrcDoc_LC.PurchLine2ReceiptLine(WarehouseReceiptHeader_PT, PurchaseLine_LT);

        end else begin
            Error(NoOrderlineSelectedErr);
        end;

        // Fashion BEDAV YB 28.11.16  ...
    end;
}

