/// <summary>
/// [order-correction]
/// Modules: 
/// </summary>
codeunit 5079261 "BET FN Order Correction Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Order Correction Header" = rmd,
                      tabledata "BET FN Order Correction Line" = rid,
                      tabledata "BET FN Order Correction Buffer" = rimd,
                      tabledata "BET FN Posting Order Cor Ent" = ri,
                      tabledata "BET FN Posting Order Cor Hdr" = ri,
                      tabledata "BET FN Posting Order Cor Ln" = ri,
                      tabledata "Customer" = r,
                      tabledata "Extended Text Line" = r,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Comment Line" = rimd,
                      tabledata "Sales Header" = rid,
                      tabledata "Sales Line" = rmi,
                      tabledata "Standard Text" = r,
                      tabledata "Warehouse Shipment Line" = rm;

    var
        TempSalesHeader_GTT: Record "Sales Header" temporary;
        LastCorrectionEntryNo_G: Integer;

    procedure ReleaseDocument(var OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        NothingToReleaseErr: Label 'Nothing to release.';
    begin
        if OrderCorrectionHeader_PT.Status = OrderCorrectionHeader_PT.Status::Released then
            exit;

        case OrderCorrectionHeader_PT.Type of
            OrderCorrectionHeader_PT.Type::Substitute:
                OrderCorrectionHeader_PT.TestField(OrderCorrectionHeader_PT."Cancel Reason Code");
            else
                OnReleaseDocumentOnTestFieldsElseCase(OrderCorrectionHeader_PT);
        end;

        OnBeforeCheckEmptyLines(OrderCorrectionHeader_PT);

        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        OnBeforeNothingToReleaseErr(OrderCorrectionHeader_PT, OrderCorrectionLine_LT);
        if OrderCorrectionLine_LT.IsEmpty() then
            Error(NothingToReleaseErr);

        CheckLines(OrderCorrectionHeader_PT);

        OrderCorrectionHeader_PT.Status := OrderCorrectionHeader_PT.Status::Released;
        OnBeforeModifyReleaseDocument(OrderCorrectionHeader_PT);
        OrderCorrectionHeader_PT.Modify();
        OnAfterModifyReleaseDocument(OrderCorrectionHeader_PT);

    end;

    procedure ReopenDocument(var OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    begin
        if OrderCorrectionHeader_PT.Status = OrderCorrectionHeader_PT.Status::Open then
            exit;

        OrderCorrectionHeader_PT.Status := OrderCorrectionHeader_PT.Status::Open;
        OrderCorrectionHeader_PT.Modify();

        OnAfterReopen(OrderCorrectionHeader_PT);

    end;

    procedure GetAllVariantsinCorrectionLine(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line")
    var
        OrderCorrectionHeader_LT: Record "BET FN Order Correction Header";
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        TempOrderCorrectionLine_LTT: Record "BET FN Order Correction Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        Nextcounter_L: Integer;
    begin
        TempOrderCorrectionLine_LTT := OrderCorrectionLine_PT;
        if OrderCorrectionLine_PT.Delete(true) then;

        OrderCorrectionHeader_LT.Get(OrderCorrectionLine_PT."Document No.");
        OrderCorrectionHeader_LT.TestField(Status, OrderCorrectionHeader_LT.Status::Open);

        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionLine_PT."Document No.");
        if OrderCorrectionLine_LT.FindLast() then
            Nextcounter_L := OrderCorrectionLine_LT."Line No." + 10000
        else
            Nextcounter_L := 10000;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", TempOrderCorrectionLine_LTT."Item No.");
        if ItemVariant_LT.FindSet() then
            repeat
                Clear(OrderCorrectionLine_LT);
                OrderCorrectionLine_LT.Init();
                OrderCorrectionLine_LT."Document No." := OrderCorrectionHeader_LT."No.";
                OrderCorrectionLine_LT."Line No." := Nextcounter_L;
                Nextcounter_L += 10000;

                OrderCorrectionLine_LT.Validate("Item No.", ItemVariant_LT."Item No.");
                OrderCorrectionLine_LT.Validate("Substitute Item No.", TempOrderCorrectionLine_LTT."Substitute Item No.");
                OrderCorrectionLine_LT.Validate("Variant Code", ItemVariant_LT.Code);
                // in Variant Code - OnValidate() verschoben
                /*
                OrderCorrectionLine_LT."Substitute Colour" := TempOrderCorrectionLine_LT."Substitute Colour";
                OrderCorrectionLine_LT."Substitute Size Run" := TempOrderCorrectionLine_LT."Substitute Size Run";

                ItemVariant2_LT.Reset();
                ItemVariant2_LT.SetCurrentKey("Item No.","Size Run",Size,Colour);
                ItemVariant2_LT.SetRange("Item No.",TempOrderCorrectionLine_LT."Substitute Item No.");
                ItemVariant2_LT.SetRange("Size Run",TempOrderCorrectionLine_LT."Substitute Size Run");
                ItemVariant2_LT.SetRange(Size,ItemVariant_LT.Size);
                ItemVariant2_LT.SetRange(Colour,TempOrderCorrectionLine_LT.Colour);  
                if ItemVariant2_LT.FindFirst() then
                  OrderCorrectionLine_LT.Validate("Substitute Size",ItemVariant2_LT.Size);
                */
                OrderCorrectionLine_LT.Insert(true);
            until ItemVariant_LT.Next() = 0;

        if OrderCorrectionLine_PT.Get(TempOrderCorrectionLine_LTT."Document No.", TempOrderCorrectionLine_LTT."Line No.") then;

        OnAfterGetAllVariantsinCorrectionLine(OrderCorrectionLine_PT, OrderCorrectionHeader_LT);

    end;

    procedure CreateStatisticBuffer(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; CorrectionDocInfoBuffer_PT: Record "BET FN Order Correction Buffer"; CompressType_P: Option "Source No.","Source No - Item Variant"; ShowForm_P: Boolean)
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        SalesLine_LT: Record "Sales Line";
        QuantityToCancel_L: Decimal;
        Window_L: Dialog;
        a_L: Integer;
        Count1_L: Integer;
        Count2_L: Integer;
        LineTxt: Label 'Line #1####### @2@@@@@@@@@@@@@@@@@@@@@@@', Comment = '%1 %2';
    begin
        CorrectionDocInfoBuffer_PT.DeleteAll();

        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.CopyFilters(OrderCorrectionLine_PT);
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        Window_L.Open(LineTxt);
        Count1_L := OrderCorrectionLine_LT.Count();
        Count2_L := Count1_L div 100;
        if Count2_L = 0 then
            Count2_L := 1;
        a_L := 0;

        if OrderCorrectionLine_LT.FindSet(true) then
            repeat
                a_L += 1;
                if a_L mod Count2_L = 0 then begin
                    Window_L.Update(1, OrderCorrectionLine_LT."Line No.");
                    Window_L.Update(2, Round(a_L / Count1_L * 9999, 1));
                end;

                if OrderCorrectionHeader_PT."Process Sales Orders" then begin
                    FilterSalesLines(OrderCorrectionHeader_PT, OrderCorrectionLine_LT, SalesLine_LT);
                    if SalesLine_LT.FindSet() then
                        repeat
                            if Decide2CorrectSourceLine2(OrderCorrectionHeader_PT.Type,
                                                        Database::"Sales Line", SalesLine_LT."Document Type",
                                                        SalesLine_LT."Document No.", SalesLine_LT."Line No.",
                                                        SalesLine_LT."Outstanding Quantity",
                                                        SalesLine_LT."Shipment Date",
                                                        OrderCorrectionLine_PT."New Shipment Date",
                                                        QuantityToCancel_L)
                            then
                                FillStatisticBuffer(OrderCorrectionLine_LT, CorrectionDocInfoBuffer_PT, CompressType_P,
                                                    Database::"Sales Line",                  //--> Sales Line
                                                    SalesLine_LT."Document Type",
                                                    SalesLine_LT."Document No.",
                                                    0,                                       //--> Customer
                                                    SalesLine_LT."Sell-to Customer No.",
                                                    QuantityToCancel_L);
                        until SalesLine_LT.Next() = 0;
                end;

            until OrderCorrectionLine_LT.Next() = 0;
        Window_L.Close();

        if ShowForm_P then
            Page.Run(Page::"BET FN Order Correction Buffer", CorrectionDocInfoBuffer_PT);
    end;

    procedure FillStatisticBuffer(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var CorrectionDocInfoBuffer_PT: Record "BET FN Order Correction Buffer"; CompressType_P: Option "Source No.","Source No - Item Variant"; DocumentTableNo_P: Integer; DocumentType_P: Enum "Sales Document Type"; DocumentNo_P: Code[20]; SourceType_P: Integer; SourceNo_P: Code[20]; OutStandingQty_P: Decimal)
    var
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        FormatAddress_LC: Codeunit "Format Address";
        Addr_L: array[8] of Text[100];
    begin
        CorrectionDocInfoBuffer_PT.Reset();
        CorrectionDocInfoBuffer_PT.SetRange("Document Table No.", DocumentTableNo_P);
        CorrectionDocInfoBuffer_PT.SetRange("Document Type", DocumentType_P);
        CorrectionDocInfoBuffer_PT.SetRange("Document No.", DocumentNo_P);
        CorrectionDocInfoBuffer_PT.SetRange("Source Type", SourceType_P);
        CorrectionDocInfoBuffer_PT.SetRange("Source No.", SourceNo_P);
        if CompressType_P = CompressType_P::"Source No - Item Variant" then begin
            CorrectionDocInfoBuffer_PT.SetRange("Item No.", OrderCorrectionLine_PT."Item No.");
            CorrectionDocInfoBuffer_PT.SetRange("Variant Code", OrderCorrectionLine_PT."Variant Code");
        end;
        if CorrectionDocInfoBuffer_PT.FindSet() then begin
            CorrectionDocInfoBuffer_PT."Affected Quantity" += OutStandingQty_P;
            CorrectionDocInfoBuffer_PT.Modify();
        end else begin
            CorrectionDocInfoBuffer_PT.Init();
            CorrectionDocInfoBuffer_PT."Document Table No." := DocumentTableNo_P;
            CorrectionDocInfoBuffer_PT."Document Type" := DocumentType_P;
            CorrectionDocInfoBuffer_PT."Document No." := DocumentNo_P;
            CorrectionDocInfoBuffer_PT."Source Type" := SourceType_P;
            CorrectionDocInfoBuffer_PT."Source No." := SourceNo_P;
            CorrectionDocInfoBuffer_PT."Line Type" := CompressType_P;

            case SourceType_P of
                0:
                    begin
                        Customer_LT.Get(CorrectionDocInfoBuffer_PT."Source No.");
                        FormatAddress_LC.Customer(Addr_L, Customer_LT);
                    end;
                1:
                    begin
                        Location_LT.Get(CopyStr(CorrectionDocInfoBuffer_PT."Source No.", 1, MaxStrLen(Location_LT."Code")));
                        LocationAddr(Addr_L, Location_LT);
                    end;
            end;
            CorrectionDocInfoBuffer_PT."Source No. Address" := Addr_L[1];
            CorrectionDocInfoBuffer_PT."Source No. Address 2" := Addr_L[2];
            CorrectionDocInfoBuffer_PT."Source No. Address 3" := Addr_L[3];
            CorrectionDocInfoBuffer_PT."Source No. Address 4" := Addr_L[4];
            CorrectionDocInfoBuffer_PT."Source No. Address 5" := Addr_L[5];
            CorrectionDocInfoBuffer_PT."Source No. Address 6" := Addr_L[6];
            CorrectionDocInfoBuffer_PT."Source No. Address 7" := Addr_L[7];
            CorrectionDocInfoBuffer_PT."Source No. Address 8" := Addr_L[8];
            CorrectionDocInfoBuffer_PT."Affected Quantity" := OutStandingQty_P;

            if CompressType_P = CompressType_P::"Source No - Item Variant" then begin
                CorrectionDocInfoBuffer_PT."Item No." := OrderCorrectionLine_PT."Item No.";
                CorrectionDocInfoBuffer_PT."Variant Code" := OrderCorrectionLine_PT."Variant Code";
                CorrectionDocInfoBuffer_PT.Colour := OrderCorrectionLine_PT.Colour;
                CorrectionDocInfoBuffer_PT."Size Run" := OrderCorrectionLine_PT."Size Run";
                CorrectionDocInfoBuffer_PT.Size := OrderCorrectionLine_PT.Size;
                CorrectionDocInfoBuffer_PT.Description := OrderCorrectionLine_PT.Description;
                CorrectionDocInfoBuffer_PT."Description 2" := OrderCorrectionLine_PT."Description 2";
                CorrectionDocInfoBuffer_PT."Colour Description" := OrderCorrectionLine_PT."Colour Description";
                CorrectionDocInfoBuffer_PT."Item No. 2" := OrderCorrectionLine_PT."Item No. 2";

                CorrectionDocInfoBuffer_PT."Substitute Item No." := OrderCorrectionLine_PT."Substitute Item No.";
                CorrectionDocInfoBuffer_PT."Substitute Variant Code" := OrderCorrectionLine_PT."Substitute Variant Code";
                CorrectionDocInfoBuffer_PT."Substitute Colour" := OrderCorrectionLine_PT."Substitute Colour";
                CorrectionDocInfoBuffer_PT."Substitute Size Run" := OrderCorrectionLine_PT."Substitute Size Run";
                CorrectionDocInfoBuffer_PT."Substitute Size" := OrderCorrectionLine_PT."Substitute Size";
                CorrectionDocInfoBuffer_PT."Substitute Description" := OrderCorrectionLine_PT."Substitute Item Descr.";
                CorrectionDocInfoBuffer_PT."Substitute Description 2" := '';
                CorrectionDocInfoBuffer_PT."Substitute Colour Description" := OrderCorrectionLine_PT."Substitute Colour Description";
                CorrectionDocInfoBuffer_PT."New Shipment Date" := OrderCorrectionLine_PT."New Shipment Date";
            end;

            OnBeforeInsertCorrBuffer(CorrectionDocInfoBuffer_PT, OrderCorrectionLine_PT);

            CorrectionDocInfoBuffer_PT.Insert();
        end;

        CorrectionDocInfoBuffer_PT.Reset();
    end;

    procedure ShowDocumentofStatisticBuffer(var OrderCorrectionBuffer_PT: Record "BET FN Order Correction Buffer")
    var
        SalesHeader_LT: Record "Sales Header";
        PageManagement: Codeunit "Page Management";
    begin
        case OrderCorrectionBuffer_PT."Document Table No." of
            Database::"Sales Line":
                begin
                    SalesHeader_LT.Reset();
                    SalesHeader_LT.SetRange("Document Type", OrderCorrectionBuffer_PT."Document Type");
                    SalesHeader_LT.SetRange("No.", OrderCorrectionBuffer_PT."Document No.");
                    Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesHeader_LT), SalesHeader_LT);
                end;
        end;
    end;

    procedure ShowDocumentofCorrEntry(var PostOrderCorrectionEntry_LT: Record "BET FN Posting Order Cor Ent")
    var
        SalesLine_LT: Record "Sales Line";
        PageManagement: Codeunit "Page Management";
    begin
        case PostOrderCorrectionEntry_LT."Source Document Table No." of
            Database::"Sales Line":
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", PostOrderCorrectionEntry_LT."Source Document Type");
                    SalesLine_LT.SetRange("Document No.", PostOrderCorrectionEntry_LT."Source Document No.");
                    SalesLine_LT.SetRange("Line No.", PostOrderCorrectionEntry_LT."Source Document Line No.");
                    Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesLine_LT), SalesLine_LT);
                end;
        end;
    end;

    local procedure Decide2CorrectSourceLine2(
        CorrectionType: Enum "BET FN Order Correction Type";
        SourceType_P: Integer;
        DocumentType: Enum "Sales Document Type";
        DocumentNo: Code[20];
        DocumentLineNo: Integer;
        OutStandingQty: Decimal;
        OldShipmentDate: Date;
        NewShipmentDate_P: Date; var QtyToCorrect: Decimal
    ) CorrectSourceLine: Boolean
    var
        SalesLine: Record "Sales Line";
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
    begin
        CorrectSourceLine := false;
        QtyToCorrect := 0;

        if OutStandingQty = 0 then
            exit;

        case CorrectionType of
            CorrectionType::"New Shipment Date":
                if OldShipmentDate = NewShipmentDate_P then
                    exit;
        end;

        WarehouseShipmentLine.Reset();
        WarehouseShipmentLine.SetCurrentKey("Source No.", "Source Line No.", "Source Subtype", "Source Type");
        WarehouseShipmentLine.SetRange("Source Type", SourceType_P);
        WarehouseShipmentLine.SetRange("Source Subtype", DocumentType);
        WarehouseShipmentLine.SetRange("Source No.", DocumentNo);
        WarehouseShipmentLine.SetRange("Source Line No.", DocumentLineNo);

        WarehouseShipmentLine.CalcSums("Qty. Outstanding (Base)");
        QtyToCorrect := OutStandingQty - WarehouseShipmentLine."Qty. Outstanding (Base)";

        if SourceType_P = Database::"Sales Line" then begin
            SalesLine.Get(DocumentType, DocumentNo, DocumentLineNo);
            CheckAssocPurchOrder(SalesLine, QtyToCorrect);
        end;

        if QtyToCorrect = 0 then
            exit(false);

        exit(true);
    end;

    procedure CheckAssocPurchOrder(SalesLine_PT: Record "Sales Line"; var QtytoCancel_P: Decimal)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCheckAssocPurchOrder(SalesLine_PT, QtytoCancel_P, IsHandled);
        if IsHandled then
            exit;

        if (SalesLine_PT."Purch. Order Line No." <> 0) or
         (SalesLine_PT."Special Order Purch. Line No." <> 0) then
            QtytoCancel_P := 0;
    end;

    procedure GetNewLineNo(DocumentTableNo_P: Integer; DocumentType_P: Enum "Sales Document Type"; DocumentNo_P: Code[20];
                                                                           DocumentLineNo_P: Integer): Integer
    var
        PurchaseLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        NewSalesLine: Record "Sales Line";
        NewLineNo: Integer;
        LineNoNotKnownErr: Label 'Line No. ist not known.';
    begin
        case DocumentTableNo_P of
            Database::"Sales Line":
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document Type", DocumentType_P);
                    SalesLine_LT.SetRange("Document No.", DocumentNo_P);
                    SalesLine_LT.SetFilter("Line No.", '>%1', DocumentLineNo_P);
                    if SalesLine_LT.FindFirst() then begin
                        NewLineNo := DocumentLineNo_P + Round((SalesLine_LT."Line No." - DocumentLineNo_P) / 2, 1);
                        NewSalesLine.Reset();
                        NewSalesLine.SetRange("Document Type", SalesLine_LT."Document Type");
                        NewSalesLine.SetRange("Document No.", SalesLine_LT."Document No.");
                        NewSalesLine.SetRange("Line No.", NewLineNo);
                        if NewSalesLine.IsEmpty() then
                            exit(NewLineNo)
                        else begin
                            SalesLine_LT.SetRange("Line No.");
                            SalesLine_LT.FindLast();
                            exit(SalesLine_LT."Line No." + 10000);
                        end;
                    end;
                    exit(DocumentLineNo_P + 10000);
                end;
            Database::"Purchase Line":
                begin
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", DocumentType_P);
                    PurchaseLine_LT.SetRange("Document No.", DocumentNo_P);
                    PurchaseLine_LT.SetFilter("Line No.", '>%1', DocumentLineNo_P);
                    if PurchaseLine_LT.FindFirst() then
                        exit(DocumentLineNo_P + Round((PurchaseLine_LT."Line No." - DocumentLineNo_P) / 2, 1))
                    else
                        exit(DocumentLineNo_P + 10000);
                end;
            else
                Error(LineNoNotKnownErr);
        end;
    end;

    procedure FilterSalesLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine_PT: Record "Sales Line")
    var
        IsHandled: Boolean;
    begin
        OnBeforeFilterSalesLines(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine_PT, IsHandled);
        if IsHandled then
            exit;

        SalesLine_PT.Reset();
        SalesLine_PT.SetCurrentKey("No.", "Variant Code");
        SalesLine_PT.SetRange("Document Type", SalesLine_PT."Document Type"::Order);
        SalesLine_PT.SetRange(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.SetRange("No.", OrderCorrectionLine_PT."Item No.");
        SalesLine_PT.SetRange("Variant Code", OrderCorrectionLine_PT."Variant Code");
        SalesLine_PT.SetFilter("Outstanding Quantity", '>%1', 0);

        SalesLine_PT.SetRange("BET FN Lot Code", '');
        SalesLine_PT.SetFilter("BET FN Order Type Variable", OrderCorrectionHeader_PT."Order Type (variable)");
        SalesLine_PT.SetFilter("Sell-to Customer No.", OrderCorrectionHeader_PT."Customer Filter");
        SalesLine_PT.SetFilter("Shipment Date", OrderCorrectionHeader_PT."Shipment Date Filter");
        SalesLine_PT.SetFilter("BET FN Order Season", OrderCorrectionHeader_PT."Order Season");
        SalesLine_PT.SetFilter("BET FN Agent No", OrderCorrectionHeader_PT."Agent Filter");
        SalesLine_PT.SetFilter("Location Code", OrderCorrectionHeader_PT."Location Filter");

        if (OrderCorrectionHeader_PT."From Order No." <> '') and (OrderCorrectionHeader_PT."To Order No." = '') then
            SalesLine_PT.SetFilter("Document No.", '%1..', OrderCorrectionHeader_PT."From Order No.");

        if (OrderCorrectionHeader_PT."From Order No." = '') and (OrderCorrectionHeader_PT."To Order No." <> '') then
            SalesLine_PT.SetFilter("Document No.", '..%1', OrderCorrectionHeader_PT."To Order No.");

        if (OrderCorrectionHeader_PT."From Order No." <> '') and (OrderCorrectionHeader_PT."To Order No." <> '') then
            SalesLine_PT.SetRange("Document No.", OrderCorrectionHeader_PT."From Order No.", OrderCorrectionHeader_PT."To Order No.");

        OnAfterFilterSalesLines(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine_PT);
    end;

    procedure PostDocument(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; AskQuestion_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        CorrectionEntry_LT: Record "BET FN Posting Order Cor Ent";
        PostOrderCorrectionHeader_LT: Record "BET FN Posting Order Cor Hdr";
        PostOrderCorrectionLine_LT: Record "BET FN Posting Order Cor Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        NoSeries: Codeunit "No. Series";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        EntriesExisting_L: Boolean;
        Window_L: Dialog;
        a: Integer;
        Count1: Integer;
        Count2: Integer;
        DocumentLbl: Label 'Document #3########  #1######## @2@@@@@@@@@@@@@@@@@@', Comment = '%1 %2 %3';
        PostCorrectionDocumentQst: Label 'Post Correction Document %1?', Comment = '%1';
        QuestionText_L: Text[250];
    begin
        if AskQuestion_P then begin
            /*
            if Print_P then
              QuestionText_L := Text003_L
            else
            */
            QuestionText_L := StrSubstNo(PostCorrectionDocumentQst, OrderCorrectionHeader_PT."No.");
            if not ConfirmManagement.GetResponse(QuestionText_L, false) then
                exit;
        end;
        OnBeforeCheckPostDocument(OrderCorrectionHeader_PT, AskQuestion_P);

        OrderCorrectionHeader_PT.TestField(Status, OrderCorrectionHeader_PT.Status::Released);
        if OrderCorrectionHeader_PT.Type in [OrderCorrectionHeader_PT.Type::Substitute, OrderCorrectionHeader_PT.Type::Cancel] then
            OrderCorrectionHeader_PT.TestField("Cancel Reason Code");

        FashionSetup_LT.Get();
        if FashionSetup_LT."Posted Sales Order Corrections" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Posted Sales Order Corrections"));

        CorrectionEntry_LT.Reset();
        CorrectionEntry_LT.ReadIsolation := CorrectionEntry_LT.ReadIsolation::UpdLock;

        if CorrectionEntry_LT.FindLast() then
            LastCorrectionEntryNo_G := CorrectionEntry_LT."Entry No." + 1
        else
            LastCorrectionEntryNo_G := 1;

        // Geb. Korrekturbelegkopf erstellen
        Clear(PostOrderCorrectionHeader_LT);
        PostOrderCorrectionHeader_LT.Init();
        PostOrderCorrectionHeader_LT.TransferFields(OrderCorrectionHeader_PT);
        PostOrderCorrectionHeader_LT."No. Series" := FashionSetup_LT."Posted Sales Order Corrections";
        PostOrderCorrectionHeader_LT."No." := NoSeries.GetNextNo(FashionSetup_LT."Posted Sales Order Corrections", WorkDate(), true);
        PostOrderCorrectionHeader_LT."Posting Date" := WorkDate();
        PostOrderCorrectionHeader_LT."Correction Document No." := OrderCorrectionHeader_PT."No.";
        PostOrderCorrectionHeader_LT.Insert(true);

        CorrTextCopyToPst(OrderCorrectionHeader_PT, PostOrderCorrectionHeader_LT);

        OrderCorrectionHeader_PT."Posted Corr. Document No." := PostOrderCorrectionHeader_LT."No.";

        TempSalesHeader_GTT.DeleteAll();

        // Korrekturbelegzeile buchen
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        Window_L.Open(DocumentLbl);
        Count1 := OrderCorrectionLine_LT.Count();
        Count2 := Count1 div 100;
        if Count2 = 0 then
            Count2 := 1;
        a := 0;
        Window_L.Update(3, OrderCorrectionHeader_PT."No.");
        if OrderCorrectionLine_LT.FindSet(true) then
            repeat
                a += 1;
                if a mod Count2 = 0 then begin
                    Window_L.Update(1, OrderCorrectionLine_LT."Line No.");
                    Window_L.Update(2, Round(a / Count1 * 9999, 1));
                end;
                EntriesExisting_L := false;

                // Verkaufszeilen korrigieren
                CorrectSalesLines(OrderCorrectionHeader_PT, OrderCorrectionLine_LT, false, EntriesExisting_L);

                OnBeforeInsertPostOrderCorrectionLine(OrderCorrectionHeader_PT, OrderCorrectionLine_LT, PostOrderCorrectionHeader_LT, EntriesExisting_L);

                // Geb. Korrekturbelegzeile erstellen
                PostOrderCorrectionLine_LT.Init();
                PostOrderCorrectionLine_LT.TransferFields(OrderCorrectionLine_LT);
                PostOrderCorrectionLine_LT."Document No." := PostOrderCorrectionHeader_LT."No.";
                PostOrderCorrectionLine_LT."Posting Date" := PostOrderCorrectionHeader_LT."Posting Date";
                PostOrderCorrectionLine_LT."Entries Existing" := EntriesExisting_L;
                PostOrderCorrectionLine_LT.Insert();

            until OrderCorrectionLine_LT.Next() = 0;
        Window_L.Close();

        // Globale Offene Belege wieder freigeben
        // Achtung: Muss global sein und nicht in den Unterfunktionen, da in einem Korrekturbeleg der gleiche betroffene Beleg enthalten sein
        //          sein kann. Wenn dieser über IC als VK-/ EK-Beleg in einen anderen Mandanten übertragen wird und mehrfach freigegegeben
        //          wird, werden jeweils Eingangstransaktionen versendet, welche doppelt jedoch nicht verarbeitet werden können!!!
        ReleaseGlobalOpenDocuments();

        // Korrekturbeleg löschen
        OrderCorrectionHeader_PT.Delete(true);

        /*
        if Print_P then begin
          PostOrderCorrectionHeader_LT.SetRecFilter();
          PrintCorrectionDocument(PostOrderCorrectionHeader_LT,false,true);
        end;
        */

        OnAfterPostDocument(OrderCorrectionHeader_PT, PostOrderCorrectionHeader_LT, AskQuestion_P);

    end;

    procedure CorrectSalesLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; ShowWindow_P: Boolean; var EntriesExisting_P: Boolean)
    var
        NewItem: Record Item;
        SourceItem: Record Item;
        SalesHeader: Record "Sales Header";
        NewSalesLine: Record "Sales Line";
        OldSalesLine: Record "Sales Line";
        SalesLine2: Record "Sales Line";
        SalesLine: Record "Sales Line";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mig";
        QuantityToCancel: Decimal;
        Window: Dialog;
        a: Integer;
        Count1: Integer;
        Count2: Integer;
        IsHandled: Boolean;
        CorrectionSalesLinesLbl: Label 'Correction Sales Lines #1######## @2@@@@@@@@@@@@@@@@@@', Comment = '%1';
    begin
        if not OrderCorrectionHeader_PT."Process Sales Orders" then
            exit;

        FilterSalesLines(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine);
        if ShowWindow_P then begin
            Window.Open(CorrectionSalesLinesLbl);
            Count1 := SalesLine.Count();
            Count2 := Count1 div 100;
            if Count2 = 0 then
                Count2 := 1;
            a := 0;
        end;

        if SalesLine.FindSet(true) then
            repeat
                if ShowWindow_P then begin
                    a += 1;
                    if a mod Count2 = 0 then begin
                        Window.Update(1, SalesLine."Document No.");
                        Window.Update(2, Round(a / Count1 * 9999, 1));
                    end;
                end;

                IsHandled := false;
                OnBeforeCheckDefaultItem(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine, EntriesExisting_P, IsHandled);
                if not IsHandled then begin
                    // Ursprungsartikel Prüfung ob Standardartikel
                    SourceItem.Get(OrderCorrectionLine_PT."Item No.");
                    if SourceItem."BET FN Ident Nos Type Enum" <> SourceItem."BET FN Ident Nos Type Enum"::Default then
                        OrderCorrectionLine_PT.TestField("Variant Code");
                end;

                if Decide2CorrectSourceLine2(OrderCorrectionHeader_PT.Type,
                                             Database::"Sales Line", SalesLine."Document Type",
                                             SalesLine."Document No.", SalesLine."Line No.",
                                             SalesLine."Outstanding Quantity",
                                             SalesLine."Shipment Date",
                                             OrderCorrectionLine_PT."New Shipment Date",
                                             QuantityToCancel)
                then begin

                    OldSalesLine := SalesLine;

                    OnBeforeResetStatus(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine, OldSalesLine, EntriesExisting_P, QuantityToCancel);
                    // VK-Auftrag Status zurücksetzen
                    if not TempSalesHeader_GTT.Get(SalesLine."Document Type", SalesLine."Document No.") then begin
                        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
                        OnAfterGetSalesHeader(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesHeader, SalesLine, OldSalesLine, EntriesExisting_P, QuantityToCancel);
                        if SalesHeader.Status <> SalesHeader.Status::Open then begin
                            ReleaseSalesDocument.PerformManualReopen(SalesHeader);
                            TempSalesHeader_GTT := SalesHeader;
                            TempSalesHeader_GTT.Insert();

                            //SalesLine.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                        end;
                    end;

                    SalesLine2 := SalesLine;
                    SalesLine2.Find('=');   // must exist, the sales header may have been reopened above
                    SalesLine := SalesLine2;

                    case OrderCorrectionLine_PT.Type of
                        OrderCorrectionLine_PT.Type::Substitute,
                        OrderCorrectionLine_PT.Type::Cancel:
                            begin
                                OnBeforeCancelSalesLine(OrderCorrectionLine_PT, SalesLine2, IsHandled);
                                if not IsHandled then
                                    if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then begin
                                        SalesLine2.Validate("BET FN Canceled Quantity", SalesLine2."BET FN Canceled Quantity" + QuantityToCancel);
                                        SalesLine2.Validate("BET FN Cancel Reason Code", OrderCorrectionHeader_PT."Cancel Reason Code");
                                    end else begin
                                        SalesLine2."BET FN Cancel Reason Code" := OrderCorrectionHeader_PT."Cancel Reason Code";
                                        SalesLine2.Validate("BET FN Qty. to Cancel", QuantityToCancel);
                                    end;
                                OnAfterCancelSalesLine(OrderCorrectionLine_PT, SalesLine2);

                                if OrderCorrectionLine_PT.Type = OrderCorrectionLine_PT.Type::Substitute then begin
                                    IsHandled := false;
                                    OnBeforeCreateSubstituteSalesLine(OrderCorrectionLine_PT, SalesLine2, IsHandled);
                                    if not IsHandled then begin
                                        // Ursprungsartikel Prüfung ob Standardartikel
                                        NewItem.Get(OrderCorrectionLine_PT."Substitute Item No.");
                                        if NewItem."BET FN Ident Nos Type Enum" <> NewItem."BET FN Ident Nos Type Enum"::Default then
                                            OrderCorrectionLine_PT.TestField("Substitute Variant Code");
                                        IsHandled := false;
                                        OnBeforeNewSubstituteSalesLine(OrderCorrectionLine_PT, SalesLine2, NewSalesLine, IsHandled);
                                        if not IsHandled then begin
                                            Clear(NewSalesLine);
                                            NewSalesLine.Init();
                                            NewSalesLine."Document Type" := SalesLine."Document Type";
                                            NewSalesLine."Document No." := SalesLine."Document No.";
                                            NewSalesLine."Line No." := GetNewLineNo(Database::"Sales Line", SalesLine."Document Type",
                                                                                    SalesLine."Document No.", SalesLine."Line No.");
                                            NewSalesLine.Validate(Type, SalesLine.Type);
                                            NewSalesLine.Validate("No.", OrderCorrectionLine_PT."Substitute Item No.");
                                            NewSalesLine.Validate("Variant Code", OrderCorrectionLine_PT."Substitute Variant Code");
                                            NewSalesLine.Validate("Location Code", NewSalesLine."Location Code");
                                            NewSalesLine.Validate(Quantity, QuantityToCancel);
                                            if OrderCorrectionHeader_PT."By Substitute Save Price/Disc" then begin
                                                NewSalesLine.Validate("Unit Price", SalesLine."Unit Price");
                                                NewSalesLine.Validate("Line Discount %", SalesLine."Line Discount %");
                                            end;
                                            OnBeforeInsertNewSalesLine(OrderCorrectionLine_PT, SalesLine, NewSalesLine);
                                            NewSalesLine.Insert(true);
                                        end;
                                        OnInsertTextCodeInSalesLine(SalesLine);
                                        CorrTextCopyToSalesItem(OrderCorrectionLine_PT, SalesLine);
                                        CorrTextCopyToSalesSubs(OrderCorrectionLine_PT, NewSalesLine);
                                    end;
                                    OnAfterCreateSubstituteSalesLine(OrderCorrectionLine_PT, SalesLine2, NewSalesLine);
                                end;
                            end;
                        OrderCorrectionLine_PT.Type::"New Shipment Date":
                            begin
                                UpdateShipmentDateWhseShip(OrderCorrectionLine_PT, Database::"Sales Line", SalesLine."Document Type",
                                                           SalesLine."Document No.", SalesLine."Line No.");
                                SalesLine2.Validate("Shipment Date", OrderCorrectionLine_PT."New Shipment Date");
                            end;
                        OrderCorrectionLine_PT.Type::"Order Text":
                            CorrTextCopyToSalesItem(OrderCorrectionLine_PT, SalesLine);
                        else
                            OnElseCheckTypes(OrderCorrectionLine_PT, OrderCorrectionHeader_PT, SalesLine, SalesLine2, NewSalesLine);
                    end;

                    OnAfterCheckTypes(OrderCorrectionLine_PT, OrderCorrectionHeader_PT, SalesLine, SalesLine2, NewSalesLine);

                    if SalesLine2."Unit Price" <> OldSalesLine."Unit Price" then
                        SalesLine2.Validate("Unit Price", OldSalesLine."Unit Price");
                    if SalesLine2."Line Discount %" <> OldSalesLine."Line Discount %" then
                        SalesLine2.Validate("Line Discount %", OldSalesLine."Line Discount %");
                    OnBeforeModifySalesLine(OrderCorrectionLine_PT, SalesLine2, NewSalesLine);
                    SalesLine2.Modify();
                    OnAfterModifySalesLine(OrderCorrectionLine_PT, SalesLine2, NewSalesLine);

                    EntriesExisting_P := true;

                    // Korrekturposten schreiben
                    IsHandled := false;
                    OnBeforeCreateCorrectionEntry(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine2, NewSalesLine, OldSalesLine, IsHandled);
                    if not IsHandled then
                        if not BETFNFeatureKeyMgt.IsCancelEntryEnabled() then
                            CreateCorrectionEntry(OrderCorrectionLine_PT,
                                                  OrderCorrectionHeader_PT."Posted Corr. Document No.",
                                                  Database::"Sales Line",
                                                  SalesLine2."Document Type",
                                                  SalesLine2."Document No.",
                                                  SalesLine2."Line No.",
                                                  NewSalesLine."Line No.",
                                                  0,
                                                  SalesLine2."Sell-to Customer No.",
                                                  OldSalesLine.Quantity,
                                                  SalesLine2."BET FN Canceled Quantity" - OldSalesLine."BET FN Canceled Quantity",
                                                  SalesLine2."Shipment Date")
                        else
                            CreateCorrectionEntry(OrderCorrectionLine_PT,
                                                  OrderCorrectionHeader_PT."Posted Corr. Document No.",
                                                  Database::"Sales Line",
                                                  SalesLine2."Document Type",
                                                  SalesLine2."Document No.",
                                                  SalesLine2."Line No.",
                                                  NewSalesLine."Line No.",
                                                  0,
                                                  SalesLine2."Sell-to Customer No.",
                                                  OldSalesLine.Quantity,
                                                  SalesLine2."BET FN Quantity Canceled" - OldSalesLine."BET FN Quantity Canceled",
                                                  SalesLine2."Shipment Date");

                    OnAfterCreateCorrectionEntry(OrderCorrectionHeader_PT, OrderCorrectionLine_PT, SalesLine2, NewSalesLine, OldSalesLine);
                end;
            until SalesLine.Next() = 0;

        if ShowWindow_P then
            Window.Close();
    end;

    procedure CreateCorrectionEntry(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; PostedDocumentNo_P: Code[20]; DocumentTableNo_P: Integer; DocumentType_P: Enum "Sales Document Type"; DocumentNo_P: Code[20]; DocumentLineNo_P: Integer; NewDocumentLineNo_P: Integer; SourceType_P: Option Customer,Locaton; SourceNo_P: Code[20]; Qty_P: Decimal; CanceldeQty_P: Decimal; OldShipmentDate_P: Date)
    var
        PostOrderCorrectionEntry_LT: Record "BET FN Posting Order Cor Ent";
        Customer_LT: Record Customer;
        Location_LT: Record Location;
        SalesHeader_LT: Record "Sales Header";
    begin
        Clear(PostOrderCorrectionEntry_LT);
        PostOrderCorrectionEntry_LT.Init();
        PostOrderCorrectionEntry_LT."Entry No." := LastCorrectionEntryNo_G;
        LastCorrectionEntryNo_G += 1;

        PostOrderCorrectionEntry_LT."Posting Date" := OrderCorrectionLine_PT."Posting Date";
        PostOrderCorrectionEntry_LT.Type := OrderCorrectionLine_PT.Type;
        PostOrderCorrectionEntry_LT."Item No." := OrderCorrectionLine_PT."Item No.";
        PostOrderCorrectionEntry_LT.Colour := OrderCorrectionLine_PT.Colour;
        PostOrderCorrectionEntry_LT."Size Run" := OrderCorrectionLine_PT."Size Run";
        PostOrderCorrectionEntry_LT.Size := OrderCorrectionLine_PT.Size;
        PostOrderCorrectionEntry_LT."Variant Code" := OrderCorrectionLine_PT."Variant Code";
        PostOrderCorrectionEntry_LT.Description := OrderCorrectionLine_PT.Description;
        PostOrderCorrectionEntry_LT."Description 2" := OrderCorrectionLine_PT."Description 2";
        PostOrderCorrectionEntry_LT."Substitute Item No." := OrderCorrectionLine_PT."Substitute Item No.";
        PostOrderCorrectionEntry_LT."Substitute Item No. 2" := OrderCorrectionLine_PT."Substitute Item No. 2";
        PostOrderCorrectionEntry_LT."Substitute Colour" := OrderCorrectionLine_PT."Substitute Colour";
        PostOrderCorrectionEntry_LT."Substitute Size Run" := OrderCorrectionLine_PT."Substitute Size Run";
        PostOrderCorrectionEntry_LT."Substitute Size" := OrderCorrectionLine_PT."Substitute Size";
        PostOrderCorrectionEntry_LT."Substitute Variant Code" := OrderCorrectionLine_PT."Substitute Variant Code";
        PostOrderCorrectionEntry_LT."Substitute Item Description" := OrderCorrectionLine_PT."Substitute Item Descr.";
        PostOrderCorrectionEntry_LT."Posted Corr. Document No." := PostedDocumentNo_P;
        PostOrderCorrectionEntry_LT."Posted Corr. Document Line No." := OrderCorrectionLine_PT."Line No.";
        PostOrderCorrectionEntry_LT."Source Document Table No." := DocumentTableNo_P;
        PostOrderCorrectionEntry_LT."Source Document Type" := DocumentType_P;
        PostOrderCorrectionEntry_LT."Source Document No." := DocumentNo_P;
        PostOrderCorrectionEntry_LT."Source Document Line No." := DocumentLineNo_P;
        PostOrderCorrectionEntry_LT."Source Document Sub. Line No." := NewDocumentLineNo_P;
        PostOrderCorrectionEntry_LT."Source Type" := SourceType_P;
        PostOrderCorrectionEntry_LT."Source No." := SourceNo_P;

        case PostOrderCorrectionEntry_LT."Source Document Type" of
            PostOrderCorrectionEntry_LT."Source Document Type"::Order:
                if SalesHeader_LT.Get(DocumentType_P, DocumentNo_P) then begin
                    PostOrderCorrectionEntry_LT."Agent No." := SalesHeader_LT."BET FN Agent No";
                    PostOrderCorrectionEntry_LT."Customer Country" := SalesHeader_LT."Sell-to Country/Region Code";
                end;
        end;

        case PostOrderCorrectionEntry_LT."Source Type" of
            PostOrderCorrectionEntry_LT."Source Type"::Customer:
                if Customer_LT.Get(PostOrderCorrectionEntry_LT."Source No.") then
                    PostOrderCorrectionEntry_LT."Source No. Name" := Customer_LT.Name;
            PostOrderCorrectionEntry_LT."Source Type"::Location:
                if Location_LT.Get(CopyStr(PostOrderCorrectionEntry_LT."Source No.", 1, MaxStrLen(Location_LT."Code"))) then
                    PostOrderCorrectionEntry_LT."Source No. Name" := Location_LT.Name;

        end;
        PostOrderCorrectionEntry_LT.Quantity := Qty_P;
        PostOrderCorrectionEntry_LT."Source Doc. Quantity Canceled" := CanceldeQty_P;
        PostOrderCorrectionEntry_LT."Shipment Date" := OldShipmentDate_P;
        OnBeforeInsertPostOrderCorrectionEntry(PostOrderCorrectionEntry_LT, OrderCorrectionLine_PT);
        PostOrderCorrectionEntry_LT.Insert(true);
    end;

    procedure UpdateShipmentDateWhseShip(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; DocumentTableNo_P: Integer; DocumentType_P: Enum "Sales Document Type"; DocumentNo_P: Code[20];
                                                                                                                                                        DocumentLineNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        UpdateLine_L: Boolean;
    begin
        WarehouseShipmentLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
        WarehouseShipmentLine_LT.SetRange("Source Type", DocumentTableNo_P);
        WarehouseShipmentLine_LT.SetRange("Source Subtype", DocumentType_P);
        WarehouseShipmentLine_LT.SetRange("Source No.", DocumentNo_P);
        WarehouseShipmentLine_LT.SetRange("Source Line No.", DocumentLineNo_P);
        if WarehouseShipmentLine_LT.FindSet(true) then
            repeat
                UpdateLine_L := WarehouseShipmentLine_LT."Shipment Date" <> OrderCorrectionLine_PT."New Shipment Date";
                if UpdateLine_L then begin
                    WarehouseShipmentLine_LT."Shipment Date" := OrderCorrectionLine_PT."New Shipment Date";
                    WarehouseShipmentLine_LT.Modify();
                end;
            until WarehouseShipmentLine_LT.Next() = 0;
    end;

    procedure CheckLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeCheckOrderCorrectionLines(OrderCorrectionHeader_PT, IsHandled);
        if IsHandled then
            exit;
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionHeader_PT."No.");
        if OrderCorrectionLine_LT.FindSet() then
            repeat
                IsHandled := false;
                this.OnBeforeCheckLineTestFields(OrderCorrectionHeader_PT, OrderCorrectionLine_LT, IsHandled);
                if not IsHandled then begin
                    OrderCorrectionLine_LT.TestField("Item No.");
                    OrderCorrectionLine_LT.TestField(Colour);
                    OrderCorrectionLine_LT.TestField("Size Run");
                    OrderCorrectionLine_LT.TestField(Size);
                    OrderCorrectionLine_LT.TestField("Variant Code");
                end;

                case OrderCorrectionHeader_PT.Type of
                    OrderCorrectionHeader_PT.Type::Substitute:
                        begin
                            OrderCorrectionLine_LT.TestField("Substitute Item No.");
                            OrderCorrectionLine_LT.TestField("Substitute Colour");
                            OrderCorrectionLine_LT.TestField("Substitute Size Run");
                            OrderCorrectionLine_LT.TestField("Substitute Size");
                            OrderCorrectionLine_LT.TestField("Substitute Variant Code");
                        end;
                    OrderCorrectionHeader_PT.Type::"New Shipment Date":
                        OrderCorrectionLine_LT.TestField("New Shipment Date");
                end;
            until OrderCorrectionLine_LT.Next() = 0;
    end;

    procedure CheckDoubleLines(OrderCorrectionLine_PT: Record "BET FN Order Correction Line")
    var
        OrderCorrectionLine_LT: Record "BET FN Order Correction Line";
        LineExistingWithSameItemVariantErr: Label 'Line existing with same Item (%1) Variant (%2).', Comment = '%1 %2';
    begin
        OrderCorrectionLine_LT.Reset();
        OrderCorrectionLine_LT.SetRange("Document No.", OrderCorrectionLine_PT."Document No.");
        OrderCorrectionLine_LT.SetFilter("Line No.", '<>%1', OrderCorrectionLine_PT."Line No.");
        OrderCorrectionLine_LT.SetRange("Item No.", OrderCorrectionLine_PT."Item No.");
        OrderCorrectionLine_LT.SetRange("Variant Code", OrderCorrectionLine_PT."Variant Code");
        if not OrderCorrectionLine_LT.IsEmpty() then
            Error(LineExistingWithSameItemVariantErr, OrderCorrectionLine_PT."Item No.", OrderCorrectionLine_PT."Variant Code");
    end;

    procedure ReleaseGlobalOpenDocuments()
    var
        SalesHeader_LT: Record "Sales Header";
        ReleaseSalesDocument_LC: Codeunit "Release Sales Document";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeReleaseGlobalOpenDocuments(TempSalesHeader_GTT, IsHandled);
        if IsHandled then
            exit;

        TempSalesHeader_GTT.Reset();
        if TempSalesHeader_GTT.FindSet() then
            repeat
                SalesHeader_LT.Get(TempSalesHeader_GTT."Document Type", TempSalesHeader_GTT."No.");
                if CheckCorrectedSalesHeaderForRelease(SalesHeader_LT) then // bei Auftragsmenge = 0 sonst Fehler
                    ReleaseSalesDocument_LC.PerformManualRelease(SalesHeader_LT);  // Offene Auftragsköpfe wieder freigeben
            until TempSalesHeader_GTT.Next() = 0;
    end;

    procedure LocationAddr(var AddrArray: array[8] of Text[50]; var Location_PT: Record Location)
    var
        FormatAddress_LC: Codeunit "Format Address";
    begin
        FormatAddress_LC.FormatAddr(AddrArray, Location_PT.Name, Location_PT."Name 2", Location_PT.Contact, Location_PT.Address, Location_PT."Address 2", Location_PT.City, Location_PT."Post Code", Location_PT.County, Location_PT."Country/Region Code");
    end;

    procedure CorrLineTextExistItem(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"): Boolean
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079261');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        exit(not SalesCommentLine_LT.IsEmpty());
    end;

    procedure CorrLineTextShowItem(OrderCorrectionLine_PT: Record "BET FN Order Correction Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.FilterGroup(10);
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079261');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        SalesCommentLine_LT.FilterGroup(0);
        Page.Run(Page::"BET FN Order Cor Comments", SalesCommentLine_LT);
    end;

    procedure CorrLineTextExistSubst(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"): Boolean
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079262');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        exit(not SalesCommentLine_LT.IsEmpty());
    end;

    procedure CorrLineTextShowSubst(OrderCorrectionLine_PT: Record "BET FN Order Correction Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.FilterGroup(10);
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079262');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        SalesCommentLine_LT.FilterGroup(0);
        Page.Run(Page::"BET FN Order Cor Comments", SalesCommentLine_LT);
    end;

    procedure CorrLineTextDelete(OrderCorrectionLine_PT: Record "BET FN Order Correction Line")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079261', '5079262');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        if not SalesCommentLine_LT.IsEmpty() then
            SalesCommentLine_LT.DeleteAll();
    end;

    procedure PstCorrLineTextShowItem(PostOrderCorrectionLine_PT: Record "BET FN Posting Order Cor Ln")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.FilterGroup(10);
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079308');
        SalesCommentLine_LT.SetRange("No.", PostOrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", PostOrderCorrectionLine_PT."Line No.");
        SalesCommentLine_LT.FilterGroup(0);
        Page.Run(Page::"BET FN Order Cor Comments", SalesCommentLine_LT);
    end;

    procedure PstCorrLineTextShowSubs(PostOrderCorrectionLine_PT: Record "BET FN Posting Order Cor Ln")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.FilterGroup(10);
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079309');
        SalesCommentLine_LT.SetRange("No.", PostOrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", PostOrderCorrectionLine_PT."Line No.");
        SalesCommentLine_LT.FilterGroup(0);
        Page.Run(Page::"BET FN Order Cor Comments", SalesCommentLine_LT);
    end;

    procedure PstCorrLineTextDelete(PostOrderCorrectionLine_PT: Record "BET FN Posting Order Cor Ln")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079308', '5079309');
        SalesCommentLine_LT.SetRange("No.", PostOrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", PostOrderCorrectionLine_PT."Line No.");
        if not SalesCommentLine_LT.IsEmpty() then
            SalesCommentLine_LT.DeleteAll();
    end;

    procedure CorrTextCopyToPst(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; PostOrderCorrectionHeader_PT: Record "BET FN Posting Order Cor Hdr")
    var
        PstSalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079261', '5079262');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionHeader_PT."No.");
        if SalesCommentLine_LT.FindSet() then
            repeat
                PstSalesCommentLine_LT.Init();
                case SalesCommentLine_LT."BET FN Source No" of
                    '5079261':
                        PstSalesCommentLine_LT."BET FN Source No" := '5079308';
                    '5079262':
                        PstSalesCommentLine_LT."BET FN Source No" := '5079309';
                end;
                PstSalesCommentLine_LT."No." := PostOrderCorrectionHeader_PT."No.";
                PstSalesCommentLine_LT."Document Line No." := SalesCommentLine_LT."Document Line No.";
                PstSalesCommentLine_LT."Line No." := SalesCommentLine_LT."Line No.";
                PstSalesCommentLine_LT.Comment := SalesCommentLine_LT.Comment;
                PstSalesCommentLine_LT."BET FN Order Confirmation" := SalesCommentLine_LT."BET FN Order Confirmation";
                PstSalesCommentLine_LT."BET FN Delivery Note" := SalesCommentLine_LT."BET FN Delivery Note";
                PstSalesCommentLine_LT."BET FN Invoice" := SalesCommentLine_LT."BET FN Invoice";
                PstSalesCommentLine_LT."BET FN Credit Memo" := SalesCommentLine_LT."BET FN Credit Memo";
                PstSalesCommentLine_LT."BET FN Picking Document" := SalesCommentLine_LT."BET FN Picking Document";
                PstSalesCommentLine_LT.Insert();
            until SalesCommentLine_LT.Next() = 0;
    end;

    procedure CorrTextCopyToSalesItem(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; SalesLine_PT: Record "Sales Line")
    var
        NewSalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
        LineNo_L: Integer;
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079261');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        if SalesCommentLine_LT.FindSet() then begin
            NewSalesCommentLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
            NewSalesCommentLine_LT.SetRange("No.", SalesLine_PT."Document No.");
            NewSalesCommentLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
            if NewSalesCommentLine_LT.FindLast() then
                LineNo_L := NewSalesCommentLine_LT."Line No.";
            NewSalesCommentLine_LT.Reset();
            repeat
                LineNo_L += 10000;
                NewSalesCommentLine_LT.Init();
                NewSalesCommentLine_LT."Document Type" := SalesLine_PT."Document Type";
                NewSalesCommentLine_LT."No." := SalesLine_PT."Document No.";
                NewSalesCommentLine_LT."Document Line No." := SalesLine_PT."Line No.";
                NewSalesCommentLine_LT."Line No." := LineNo_L;
                NewSalesCommentLine_LT.Comment := SalesCommentLine_LT.Comment;
                NewSalesCommentLine_LT."BET FN Order Confirmation" := SalesCommentLine_LT."BET FN Order Confirmation";
                NewSalesCommentLine_LT."BET FN Delivery Note" := SalesCommentLine_LT."BET FN Delivery Note";
                NewSalesCommentLine_LT."BET FN Invoice" := SalesCommentLine_LT."BET FN Invoice";
                NewSalesCommentLine_LT."BET FN Credit Memo" := SalesCommentLine_LT."BET FN Credit Memo";
                NewSalesCommentLine_LT."BET FN Picking Document" := SalesCommentLine_LT."BET FN Picking Document";
                NewSalesCommentLine_LT.Insert();
            until SalesCommentLine_LT.Next() = 0;
        end;
    end;

    procedure CorrTextCopyToSalesSubs(OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; SalesLine_PT: Record "Sales Line")
    var
        NewSalesCommentLine_LT: Record "Sales Comment Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
        LineNo_L: Integer;
    begin
        SalesCommentLine_LT.SetRange("BET FN Source No", '5079262');
        SalesCommentLine_LT.SetRange("No.", OrderCorrectionLine_PT."Document No.");
        SalesCommentLine_LT.SetRange("Document Line No.", OrderCorrectionLine_PT."Line No.");
        if SalesCommentLine_LT.FindSet() then begin
            NewSalesCommentLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
            NewSalesCommentLine_LT.SetRange("No.", SalesLine_PT."Document No.");
            NewSalesCommentLine_LT.SetRange("Document Line No.", SalesLine_PT."Line No.");
            if NewSalesCommentLine_LT.FindLast() then
                LineNo_L := NewSalesCommentLine_LT."Line No.";
            NewSalesCommentLine_LT.Reset();
            repeat
                LineNo_L += 10000;
                NewSalesCommentLine_LT.Init();
                NewSalesCommentLine_LT."Document Type" := SalesLine_PT."Document Type";
                NewSalesCommentLine_LT."No." := SalesLine_PT."Document No.";
                NewSalesCommentLine_LT."Document Line No." := SalesLine_PT."Line No.";
                NewSalesCommentLine_LT."Line No." := LineNo_L;
                NewSalesCommentLine_LT.Comment := SalesCommentLine_LT.Comment;
                NewSalesCommentLine_LT."BET FN Order Confirmation" := SalesCommentLine_LT."BET FN Order Confirmation";
                NewSalesCommentLine_LT."BET FN Delivery Note" := SalesCommentLine_LT."BET FN Delivery Note";
                NewSalesCommentLine_LT."BET FN Invoice" := SalesCommentLine_LT."BET FN Invoice";
                NewSalesCommentLine_LT."BET FN Credit Memo" := SalesCommentLine_LT."BET FN Credit Memo";
                NewSalesCommentLine_LT."BET FN Picking Document" := SalesCommentLine_LT."BET FN Picking Document";
                NewSalesCommentLine_LT.Insert();
            until SalesCommentLine_LT.Next() = 0;
        end;
    end;

    procedure CorrTextSelect(var SalesCommentLine_PT: Record "Sales Comment Line")
    var
        ExtTextLine_LT: Record "Extended Text Line";
        SalesCommentLine_LT: Record "Sales Comment Line";
        StandardText_LT: Record "Standard Text";
        LineNo_L: Integer;
    begin
        if Page.RunModal(0, StandardText_LT) = Action::LookupOK then begin
            LineNo_L := SalesCommentLine_PT."Line No.";
            SalesCommentLine_PT.Code := CopyStr(StandardText_LT.Code, 1, 10);

            ExtTextLine_LT.SetRange("Table Name", ExtTextLine_LT."Table Name"::"Standard Text");
            ExtTextLine_LT.SetRange("No.", StandardText_LT.Code);
            if ExtTextLine_LT.FindSet() then begin
                if SalesCommentLine_PT."Line No." = 0 then begin
                    LineNo_L += 10000;
                    SalesCommentLine_PT."Line No." := LineNo_L;
                end;
                SalesCommentLine_PT.Comment := CopyStr(ExtTextLine_LT.Text, 1, 80);
                //SalesCommentLine_PT."Language Code" := GetLngCode(ExtTextLine_LT."Language Code");
                if not SalesCommentLine_PT.Insert() then
                    SalesCommentLine_PT.Modify();
                if ExtTextLine_LT.Next() > 0 then
                    repeat
                        LineNo_L += 10000;
                        SalesCommentLine_LT.Init();
                        SalesCommentLine_LT."Document Type" := SalesCommentLine_PT."Document Type";
                        SalesCommentLine_LT."No." := SalesCommentLine_PT."No.";
                        SalesCommentLine_LT."Document Line No." := SalesCommentLine_PT."Document Line No.";
                        SalesCommentLine_LT."Line No." := LineNo_L;
                        SalesCommentLine_LT.Comment := CopyStr(ExtTextLine_LT.Text, 1, 80);
                        SalesCommentLine_LT."BET FN Order Confirmation" := SalesCommentLine_PT."BET FN Order Confirmation";
                        SalesCommentLine_LT."BET FN Delivery Note" := SalesCommentLine_PT."BET FN Delivery Note";
                        SalesCommentLine_LT."BET FN Invoice" := SalesCommentLine_PT."BET FN Invoice";
                        SalesCommentLine_LT."BET FN Credit Memo" := SalesCommentLine_PT."BET FN Credit Memo";
                        SalesCommentLine_LT."BET FN Picking Document" := SalesCommentLine_PT."BET FN Picking Document";
                        //SalesCommentLine_LT."Language Code" := GetLngCode(ExtTextLine_LT."Language Code");
                        SalesCommentLine_LT.Insert();
                    until ExtTextLine_LT.Next() = 0;
            end else begin
                if StandardText_LT.Description <> '' then
                    SalesCommentLine_PT.Comment := CopyStr(StandardText_LT.Description, 1, 80)
                else
                    SalesCommentLine_PT.Comment := StandardText_LT.Code;
                if SalesCommentLine_PT."Line No." = 0 then begin
                    LineNo_L += 10000;
                    SalesCommentLine_PT."Line No." := LineNo_L;
                end;
                //SalesCommentLine_PT."Language Code" := GetLngCode(ExtTextLine_LT."Language Code");
                if not SalesCommentLine_PT.Insert() then
                    SalesCommentLine_PT.Modify();
            end;
        end;
    end;

    procedure GetLngCode(Input_P: Code[10]): Code[10]
    begin
        if Input_P <> '' then
            exit(Input_P);
        exit('DEU');
    end;

    /// <summary>
    /// Checks whether a release is necessary / possible after posting the correction document.
    /// </summary>
    /// <param name="SalesHeader_PT">The sales header.</param>
    /// <returns>True if corrected. False otherwise.</returns>
    procedure CheckCorrectedSalesHeaderForRelease(var SalesHeader_PT: Record "Sales Header"): Boolean
    begin
        //nach erfolgter Korrektur prüfen, ob VK Auftrag freigebgeben werden darf 
        SalesHeader_PT.TestField("Document Type", SalesHeader_PT."Document Type"::Order);
        exit(CheckQuantityCorrectedSalesOrder(SalesHeader_PT));

    end;

    /// <summary>
    /// Checks the total quantity of the corrected sales order.
    /// Must not be zero, otherwise error in release.
    /// </summary>
    /// <param name="SalesHeader_PT">The sales header.</param>
    /// <returns>True if sales line is not empty. False otherwise.</returns>
    procedure CheckQuantityCorrectedSalesOrder(var SalesHeader_PT: Record "Sales Header"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '>%1', 0);
        SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
        exit(not SalesLine_LT.IsEmpty());
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInsertTextCodeInSalesLine(var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesLine(OrderCorrectionLine: Record "BET FN Order Correction Line"; var SalesLine2: Record "Sales Line"; var NewSalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySalesLine(OrderCorrectionLine: Record "BET FN Order Correction Line"; var SalesLine2: Record "Sales Line"; var NewSalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSubstituteSalesLine(OrderCorrectionLine: Record "BET FN Order Correction Line"; var SalesLine2: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPostOrderCorrectionEntry(var BETFNPostingOrderCorEnt: Record "BET FN Posting Order Cor Ent"; OrderCorrectionLine: Record "BET FN Order Correction Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSalesLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine_PT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFilterSalesLines(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateSubstituteSalesLine(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCancelSalesLine(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCancelSalesLine(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNewSubstituteSalesLine(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyReleaseDocument(var OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyReleaseDocument(var OrderCorrectionHeader_PT: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckPostDocument(var OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; AskQuestion_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCheckTypes(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var SalesLine_LT: Record "Sales Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnElseCheckTypes(var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var SalesLine_LT: Record "Sales Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateCorrectionEntry(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line"; var OldSalesLine_LT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateCorrectionEntry(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; var OrderCorrectionLine_PT: Record "BET FN Order Correction Line"; var SalesLine2_LT: Record "Sales Line"; var NewSalesLine_LT: Record "Sales Line"; var OldSalesLine_LT: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertNewSalesLine(var BETFNOrderCorrectionLine: Record "BET FN Order Correction Line"; var SalesLine: Record "Sales Line"; var NewSalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckAssocPurchOrder(SalesLine_PT: Record "Sales Line"; var QtytoCancel_P: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnReleaseDocumentOnTestFieldsElseCase(var OrderCorrectionHeader: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckEmptyLines(var OrderCorrectionHeader: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNothingToReleaseErr(var OrderCorrectionHeader: Record "BET FN Order Correction Header"; var OrderCorrectionLine: Record "BET FN Order Correction Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReopen(var OrderCorrectionHeader: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetAllVariantsinCorrectionLine(var OrderCorrectionLine: Record "BET FN Order Correction Line"; OrderCorrectionHeader: Record "BET FN Order Correction Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertCorrBuffer(var CorrectionDocInfoBuffer: Record "BET FN Order Correction Buffer"; OrderCorrectionLine: Record "BET FN Order Correction Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPostOrderCorrectionLine(OrderCorrectionHeader: Record "BET FN Order Correction Header"; OrderCorrectionLine: Record "BET FN Order Correction Line"; PostOrderCorrectionHeader_LT: Record "BET FN Posting Order Cor Hdr"; EntriesExisting: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPostDocument(OrderCorrectionHeader: Record "BET FN Order Correction Header"; PostOrderCorrectionHeader: Record "BET FN Posting Order Cor Hdr"; AskQuestion: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckDefaultItem(OrderCorrectionHeader: Record "BET FN Order Correction Header"; OrderCorrectionLineT: Record "BET FN Order Correction Line"; var SalesLine: Record "Sales Line"; var EntriesExisting: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeResetStatus(OrderCorrectionHeader: Record "BET FN Order Correction Header"; OrderCorrectionLineT: Record "BET FN Order Correction Line"; var SalesLine: Record "Sales Line"; var OldSalesLine: Record "Sales Line"; var EntriesExisting: Boolean; var QuantityToCancel: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterGetSalesHeader(OrderCorrectionHeader: Record "BET FN Order Correction Header"; OrderCorrectionLine: Record "BET FN Order Correction Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var OldSalesLine: Record "Sales Line"; var EntriesExisting: Boolean; var QuantityToCancel: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckOrderCorrectionLines(BETFNOrderCorrectionHeader: Record "BET FN Order Correction Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleaseGlobalOpenDocuments(var TempSalesHeader_GTT: Record "Sales Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckLineTestFields(OrderCorrectionHeader_PT: Record "BET FN Order Correction Header"; OrderCorrectionLine_LT: Record "BET FN Order Correction Line"; var IsHandled: Boolean)
    begin
    end;

}

