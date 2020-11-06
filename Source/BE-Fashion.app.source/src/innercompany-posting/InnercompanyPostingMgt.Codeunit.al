/// <summary>
/// [innercompany-posting]
/// Modules: 
/// </summary>
codeunit 5232606 "Innercompany Posting Mgt."
{
    // beterna MTH 25.07.18 KBS


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CheckPostItemShipment(var TransferShipmentHeader_PT: Record "Transfer Shipment Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 24.07.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferShipmentHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."Post as Sales" then
                IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure CheckPostItemReceipt(var TransferReceiptHeader_PT: Record "Transfer Receipt Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 24.07.19
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferReceiptHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."Post as Sales" then
                IsHandled_P := true;
    end;


    [Scope('OnPrem')]
    procedure CheckAndPostAsSalesShipment(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        PostAsSales_L: Boolean;
        Inbound_L: Boolean;
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5704 Fkt. OnRun().
        // Ursprünglich: BEDAV TJ 13.02.17
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("Post as Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckAndPostAsSalesReceipt(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "Innercompany Posting Mgt.";
        PostAsSales_L: Boolean;
        Inbound_L: Boolean;
    begin
        // beterna CLI 24.07.19
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5705 Fkt. OnRun().
        // Ursprünglich: BEDAV TJ 13.02.17
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("Post as Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        end;
    end;

    [Scope('OnPrem')]
    procedure IsSalesNeeded(TransferHeader_PT: Record "Transfer Header"; var Inbound_P: Boolean; Type_P: Option Shipment,Receipt,WithoutTransit): Boolean
    var
        SourceLocation_LT: Record Location;
        TargetLocation_LT: Record Location;
    begin
        //Fashion BEDAV TJ 08.02.17
        case Type_P of
            Type_P::Shipment:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."Transfer-from Code");
                    TargetLocation_LT.Get(TransferHeader_PT."In-Transit Code");
                end;
            Type_P::Receipt:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."In-Transit Code");
                    TargetLocation_LT.Get(TransferHeader_PT."Transfer-to Code");
                end;
            Type_P::WithoutTransit:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."Transfer-from Code");
                    TargetLocation_LT.Get(TransferHeader_PT."Transfer-to Code");
                end;
        end;

        if CheckTransferAsSales(SourceLocation_LT, TargetLocation_LT) then begin
            Inbound_P := TargetLocation_LT."Transfer with Invoice/Cr. Memo";
            exit(SourceLocation_LT."Transfer with Invoice/Cr. Memo" or TargetLocation_LT."Transfer with Invoice/Cr. Memo");
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckTransferAsSales(SourceLocation_PT: Record Location; TargetLocation_PT: Record Location): Boolean
    begin
        //Fashion BEDAV TJ 08.02.17

        //es dürfen nicht beide Lagerorte "Transfer with Invoice" haben
        //möglich über Umlagerung, kein Sales
        if (SourceLocation_PT."Transfer with Invoice/Cr. Memo" and TargetLocation_PT."Transfer with Invoice/Cr. Memo") and
          (SourceLocation_PT."Country/Region Code" = TargetLocation_PT."Country/Region Code") then
            exit(false);

        exit(SourceLocation_PT."Transfer with Invoice/Cr. Memo" or TargetLocation_PT."Transfer with Invoice/Cr. Memo");
    end;

    [Scope('OnPrem')]
    procedure PostTransferAsInvoiceFromTransferDocument(var TransferHeader_PT: Record "Transfer Header"; Inbound_P: Boolean; Type_P: Option Shipment,Receipt,WithoutTransit)
    var
        FashionSetup_LT: Record "Fashion Setup";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        PostAsInvoiceSalesLine_LT: Record "Sales Line";
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoicePurchLine_LT: Record "Purchase Line";
        TransferLine_LT: Record "Transfer Line";
        TargetLocation_LT: Record Location;
        SourceLocation_LT: Record Location;
        TempLocation_LTT: Record Location temporary;
        Item_LT: Record Item;
        PurchPost_LC: Codeunit "Purch.-Post";
        SalesPost_LC: Codeunit "Sales-Post";
        ItemCostManagement_LC: Codeunit ItemCostManagement;
        FashionSetupMgt_LC: Codeunit "Fashion Setup Mgt.";
        NextLineNo_L: Integer;
        AVGCost_LCY_L: Decimal;
        AVGCost_ACY_L: Decimal;
        NoAverageCostFoundErr: Label 'No average cost found for item %1.', Comment = '%1';
    begin
        //Fashion BEDAV TJ 08.02.17
        case Type_P of
            Type_P::Shipment:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."Transfer-from Code");
                    TargetLocation_LT.Get(TransferHeader_PT."In-Transit Code");
                end;
            Type_P::Receipt:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."In-Transit Code");
                    TargetLocation_LT.Get(TransferHeader_PT."Transfer-to Code");
                end;
            Type_P::WithoutTransit:
                begin
                    SourceLocation_LT.Get(TransferHeader_PT."Transfer-from Code");
                    TargetLocation_LT.Get(TransferHeader_PT."Transfer-to Code");
                end;
        end;

        if Inbound_P then begin
            TargetLocation_LT.TestField("Buy-from Vendor No.");
            TargetLocation_LT.TestField("Sell-to Customer No.");
            TempLocation_LTT := TargetLocation_LT;
        end else begin
            SourceLocation_LT.TestField("Buy-from Vendor No.");
            SourceLocation_LT.TestField("Sell-to Customer No.");
            TempLocation_LTT := SourceLocation_LT;
            TransferHeader_PT.TestField("Return Reason Code");
        end;

        CheckCustomerAndVendor(TempLocation_LTT);

        if (TargetLocation_LT."Transfer with Invoice/Cr. Memo" or SourceLocation_LT."Transfer with Invoice/Cr. Memo") then begin
            TransferLine_LT.Reset();
            TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
            TransferLine_LT.SetFilter(TransferLine_LT."Qty. to Ship", '>%1', 0);
            if TransferLine_LT.FindSet(true, true) then begin
                //Verkaufskopf Rechnung/Gutschrift
                PostAsInvoiceSalesHeader_LT.Init();

                if Inbound_P then
                    PostAsInvoiceSalesHeader_LT."Document Type" := PostAsInvoiceSalesHeader_LT."Document Type"::Invoice
                else
                    PostAsInvoiceSalesHeader_LT."Document Type" := PostAsInvoiceSalesHeader_LT."Document Type"::"Credit Memo";

                PostAsInvoiceSalesHeader_LT.Insert(true);

                PostAsInvoiceSalesHeader_LT.Validate("Sell-to Customer No.", TempLocation_LTT."Sell-to Customer No.");
                PostAsInvoiceSalesHeader_LT."Your Reference" := TransferHeader_PT."No.";

                PostAsInvoiceSalesHeader_LT.Validate("Order Date", TransferHeader_PT."Posting Date");
                PostAsInvoiceSalesHeader_LT.Validate("Posting Date", TransferHeader_PT."Posting Date");
                PostAsInvoiceSalesHeader_LT.Validate("Shipment Date", TransferHeader_PT."Posting Date");

                if not Inbound_P then
                    PostAsInvoiceSalesHeader_LT.Validate("Location Code", TargetLocation_LT.Code)
                else
                    PostAsInvoiceSalesHeader_LT.Validate("Location Code", SourceLocation_LT.Code);

                PostAsInvoiceSalesHeader_LT."Transfer Order No." := TransferHeader_PT."No.";

                // beterna MTH 25.07.18...
                if TransferHeader_PT."Source Type" = Database::"Component Providing Header" then
                    PostAsInvoiceSalesHeader_LT."Comp. Prov. Document No." := TransferHeader_PT."No.";
                // ...beterna MTH 25.07.18

                PostAsInvoiceSalesHeader_LT."Source Type" := Database::"Transfer Header";
                PostAsInvoiceSalesHeader_LT."Source No." := TransferHeader_PT."No.";

                PostAsInvoiceSalesHeader_LT.Modify();

                //Einkaufskopf Rechnung/Gutschrift
                PostAsInvoicePurchHeader_LT.Init();

                if Inbound_P then
                    PostAsInvoicePurchHeader_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type"::Invoice
                else
                    PostAsInvoicePurchHeader_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type"::"Credit Memo";

                PostAsInvoicePurchHeader_LT."Vendor Invoice No." := PostAsInvoiceSalesHeader_LT."No.";
                PostAsInvoicePurchHeader_LT.Insert(true);

                PostAsInvoicePurchHeader_LT.Validate("Buy-from Vendor No.", TempLocation_LTT."Buy-from Vendor No.");
                PostAsInvoicePurchHeader_LT."Your Reference" := TransferHeader_PT."No.";
                PostAsInvoicePurchHeader_LT.Validate("Order Date", TransferHeader_PT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Posting Date", TransferHeader_PT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Document Date", PostAsInvoicePurchHeader_LT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Expected Receipt Date", TransferHeader_PT."Posting Date");

                if not Inbound_P then
                    PostAsInvoicePurchHeader_LT.Validate("Location Code", SourceLocation_LT.Code)
                else
                    PostAsInvoicePurchHeader_LT.Validate("Location Code", TargetLocation_LT.Code);

                PostAsInvoicePurchHeader_LT."Transfer Order No." := TransferHeader_PT."No.";

                // beterna MTH 25.07.18...
                if TransferHeader_PT."Source Type" = Database::"Component Providing Header" then
                    PostAsInvoicePurchHeader_LT."Comp. Prov. Document No." := TransferHeader_PT."Source No.";
                // ...beterna MTH 25.07.18

                if PostAsInvoicePurchHeader_LT."Document Type" = PostAsInvoicePurchHeader_LT."Document Type"::"Credit Memo" then
                    PostAsInvoicePurchHeader_LT."Vendor Cr. Memo No." := PostAsInvoiceSalesHeader_LT."No.";

                PostAsInvoicePurchHeader_LT."Source Type" := Database::"Transfer Header";
                PostAsInvoicePurchHeader_LT."Source No." := TransferHeader_PT."No.";

                PostAsInvoicePurchHeader_LT.Modify();

                repeat
                    //Erstelle Zeilen
                    NextLineNo_L := NextLineNo_L + 10000;

                    //Verkaufszeilen
                    PostAsInvoiceSalesLine_LT.Init();
                    PostAsInvoiceSalesLine_LT."Document Type" := PostAsInvoiceSalesHeader_LT."Document Type";
                    PostAsInvoiceSalesLine_LT."Document No." := PostAsInvoiceSalesHeader_LT."No.";
                    PostAsInvoiceSalesLine_LT."Line No." := NextLineNo_L;
                    PostAsInvoiceSalesLine_LT.Insert(true);

                    PostAsInvoiceSalesLine_LT.Validate(Type, PostAsInvoiceSalesLine_LT.Type::Item);
                    PostAsInvoiceSalesLine_LT.Validate("No.", TransferLine_LT."Item No.");
                    PostAsInvoiceSalesLine_LT."Is Innercompany Posting" := TransferLine_LT."Is Innercompany Posting";
                    PostAsInvoiceSalesLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
                    PostAsInvoiceSalesLine_LT.Validate(Quantity, TransferLine_LT."Qty. to Ship");

                    // beterna MTH 25.07.18...
                    if TransferLine_LT."Source Type" = Database::"Component Providing Line" then begin
                        PostAsInvoiceSalesLine_LT."Comp. Prov. Document No." := TransferLine_LT."Source No.";
                        PostAsInvoiceSalesLine_LT."Comp. Prov. Line No." := TransferLine_LT."Source Line No.";
                    end;
                    // ...beterna MTH 25.07.18

                    //Einkaufszeilen
                    PostAsInvoicePurchLine_LT.Init();
                    PostAsInvoicePurchLine_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type";
                    PostAsInvoicePurchLine_LT."Document No." := PostAsInvoicePurchHeader_LT."No.";
                    PostAsInvoicePurchLine_LT."Line No." := NextLineNo_L;
                    PostAsInvoicePurchLine_LT.Insert(true);

                    PostAsInvoicePurchLine_LT.Validate(Type, PostAsInvoicePurchLine_LT.Type::Item);
                    PostAsInvoicePurchLine_LT.Validate("No.", TransferLine_LT."Item No.");
                    PostAsInvoicePurchLine_LT."Is Innercompany Posting" := TransferLine_LT."Is Innercompany Posting";
                    PostAsInvoicePurchLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
                    PostAsInvoicePurchLine_LT.Validate(Quantity, PostAsInvoiceSalesLine_LT.Quantity);

                    //Reklamationsgründe validieren, wenn notwendig und vorhanden
                    if (PostAsInvoiceSalesHeader_LT."Document Type" = PostAsInvoiceSalesHeader_LT."Document Type"::"Credit Memo") and
                       (TransferHeader_PT."Return Reason Code" <> '') then begin
                        PostAsInvoicePurchLine_LT.Validate("Return Reason Code", TransferHeader_PT."Return Reason Code");
                        PostAsInvoiceSalesLine_LT.Validate("Return Reason Code", TransferHeader_PT."Return Reason Code");
                    end;

                    // beterna MTH 25.07.18...
                    if TransferLine_LT."Source Type" = Database::"Component Providing Line" then begin
                        PostAsInvoicePurchLine_LT."Comp. Prov. Document No." := TransferLine_LT."Source No.";
                        PostAsInvoicePurchLine_LT."Comp. Prov. Line No." := TransferLine_LT."Source Line No.";
                    end;
                    // ...beterna MTH 25.07.18

                    if Item_LT."No." <> TransferLine_LT."Item No." then
                        Item_LT.Get(TransferLine_LT."Item No.");

                    Item_LT.SetRange("Variant Filter", TransferLine_LT."Variant Code");
                    Item_LT.SetRange("Location Filter", TransferLine_LT."Transfer-from Code");  //Abgebender Lagerort bestimmt
                    ItemCostManagement_LC.CalculateAverageCost(Item_LT, AVGCost_LCY_L, AVGCost_ACY_L);

                    if AVGCost_LCY_L = 0 then
                        AVGCost_LCY_L := Item_LT."Last Direct Cost";  //EK Preis aus Artikel

                    // AVGCost_LCY_L darf nicht 0 sein, da die Verkaufsrechnung sonst nicht freigegeben werden kann
                    FashionSetupMgt_LC.GetFashionSetup(FashionSetup_LT);
                    if FashionSetup_LT."Check Sales Doc. Unit Price" and (AVGCost_LCY_L = 0) then
                        Error(NoAverageCostFoundErr, Item_LT."No.");

                    PostAsInvoicePurchLine_LT.Validate("Direct Unit Cost", AVGCost_LCY_L);
                    PostAsInvoicePurchLine_LT.Modify();

                    PostAsInvoiceSalesLine_LT.Validate("Unit Price", AVGCost_LCY_L);
                    PostAsInvoiceSalesLine_LT.Modify();

                    PostAsInvoiceSalesLine_LT.TestField("VAT Calculation Type", PostAsInvoicePurchLine_LT."VAT Calculation Type");
                until TransferLine_LT.Next() = 0;
                Clear(SalesPost_LC);
                SalesPost_LC.SetSuppressCommit(true);
                SalesPost_LC.Run(PostAsInvoiceSalesHeader_LT);
                Clear(PurchPost_LC);
                PurchPost_LC.SetSuppressCommit(true);
                PurchPost_LC.Run(PostAsInvoicePurchHeader_LT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure PostTransferAsInvoiceFromSalesDocument(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; var HeaderCreated_P: Boolean; var InvoiceLineNo_P: Integer; var PostAsInvoiceSalesHeader_PT: Record "Sales Header"; var PostAsInvoiceSalesLine_PT: Record "Sales Line"; var PostAsInvoicePurchHeader_PT: Record "Purchase Header"; var PostAsInvoicePurchLine_PT: Record "Purchase Line")
    var
        Location_LT: Record Location;
        Item_LT: Record Item;
        ItemCostManagement_LC: Codeunit ItemCostManagement;
        AVGCost_LCY_L: Decimal;
        AVGCost_ACY_L: Decimal;
    begin
        //Erstelle Köpfe
        if not HeaderCreated_P then begin
            Location_LT.Get(SalesHeader_PT."Transfer Cust. Location Code");
            Location_LT.TestField("Buy-from Vendor No.");
            Location_LT.TestField("Sell-to Customer No.");

            CheckCustomerAndVendor(Location_LT);

            //Verkaufskopf Rechnung/Gutschrift
            PostAsInvoiceSalesHeader_PT.Init();
            if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
                PostAsInvoiceSalesHeader_PT."Document Type" := PostAsInvoiceSalesHeader_PT."Document Type"::Invoice
            else
                PostAsInvoiceSalesHeader_PT."Document Type" := PostAsInvoiceSalesHeader_PT."Document Type"::"Credit Memo";
            PostAsInvoiceSalesHeader_PT.Insert(true);

            PostAsInvoiceSalesHeader_PT.Validate("Sell-to Customer No.", Location_LT."Sell-to Customer No.");
            PostAsInvoiceSalesHeader_PT."Your Reference" := SalesHeader_PT."No.";
            PostAsInvoiceSalesHeader_PT.Validate("Order Date", SalesHeader_PT."Posting Date");
            PostAsInvoiceSalesHeader_PT.Validate("Posting Date", SalesHeader_PT."Posting Date");
            PostAsInvoiceSalesHeader_PT.Validate("Shipment Date", SalesHeader_PT."Shipment Date");
            PostAsInvoiceSalesHeader_PT.Validate("Currency Code", SalesHeader_PT."Currency Code");
            PostAsInvoiceSalesHeader_PT.Validate("Location Code", SalesHeader_PT."Location Code");
            PostAsInvoiceSalesHeader_PT.Validate("Ship-to Code", '');
            PostAsInvoiceSalesHeader_PT."Ship-to Name" := SalesHeader_PT."Ship-to Name";
            PostAsInvoiceSalesHeader_PT."Ship-to Name 2" := SalesHeader_PT."Ship-to Name 2";
            PostAsInvoiceSalesHeader_PT."Ship-to Address" := SalesHeader_PT."Ship-to Address";
            PostAsInvoiceSalesHeader_PT."Ship-to Address 2" := SalesHeader_PT."Ship-to Address 2";
            PostAsInvoiceSalesHeader_PT."Ship-to City" := SalesHeader_PT."Ship-to City";
            PostAsInvoiceSalesHeader_PT."Ship-to Contact" := SalesHeader_PT."Ship-to Contact";
            PostAsInvoiceSalesHeader_PT."Ship-to Post Code" := SalesHeader_PT."Ship-to Post Code";
            PostAsInvoiceSalesHeader_PT."Ship-to County" := SalesHeader_PT."Ship-to County";
            PostAsInvoiceSalesHeader_PT."Ship-to Country/Region Code" := SalesHeader_PT."Ship-to Country/Region Code";
            PostAsInvoiceSalesHeader_PT."Source Type" := Database::"Sales Header";
            PostAsInvoiceSalesHeader_PT."Source Subtype" := SalesHeader_PT."Document Type".AsInteger();
            PostAsInvoiceSalesHeader_PT."Source No." := SalesHeader_PT."No.";
            PostAsInvoiceSalesHeader_PT.Modify();

            //Einkaufskopf
            PostAsInvoicePurchHeader_PT.Init();
            if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then begin
                PostAsInvoicePurchHeader_PT."Document Type" := PostAsInvoicePurchHeader_PT."Document Type"::Invoice;
                PostAsInvoicePurchHeader_PT."Vendor Invoice No." := PostAsInvoiceSalesHeader_PT."No.";
            end else begin
                PostAsInvoicePurchHeader_PT."Document Type" := PostAsInvoicePurchHeader_PT."Document Type"::"Credit Memo";
                PostAsInvoicePurchHeader_PT."Vendor Cr. Memo No." := PostAsInvoiceSalesHeader_PT."No.";
            end;

            PostAsInvoicePurchHeader_PT.Insert(true);

            PostAsInvoicePurchHeader_PT.Validate("Buy-from Vendor No.", Location_LT."Buy-from Vendor No.");
            PostAsInvoicePurchHeader_PT."Your Reference" := SalesHeader_PT."No.";
            PostAsInvoicePurchHeader_PT.Validate("Order Date", SalesHeader_PT."Posting Date");
            PostAsInvoicePurchHeader_PT.Validate("Posting Date", SalesHeader_PT."Posting Date");
            PostAsInvoicePurchHeader_PT.Validate("Document Date", PostAsInvoicePurchHeader_PT."Posting Date");

            PostAsInvoicePurchHeader_PT.Validate("Expected Receipt Date", SalesHeader_PT."Shipment Date");
            PostAsInvoicePurchHeader_PT.Validate("Currency Code", SalesHeader_PT."Currency Code");
            PostAsInvoicePurchHeader_PT.Validate("Location Code", SalesHeader_PT."Transfer Cust. Location Code");

            PostAsInvoicePurchHeader_PT."Source Type" := Database::"Sales Header";
            PostAsInvoicePurchHeader_PT."Source Subtype" := SalesHeader_PT."Document Type".AsInteger();
            PostAsInvoicePurchHeader_PT."Source No." := SalesHeader_PT."No.";
            PostAsInvoicePurchHeader_PT.Modify();
            HeaderCreated_P := true;
        end;
        //Ende Köpfe
        //Erstelle Zeilen
        InvoiceLineNo_P := InvoiceLineNo_P + 10000;

        //Verkaufszeilen
        PostAsInvoiceSalesLine_PT.Init();
        PostAsInvoiceSalesLine_PT."Document Type" := PostAsInvoiceSalesHeader_PT."Document Type";
        PostAsInvoiceSalesLine_PT."Document No." := PostAsInvoiceSalesHeader_PT."No.";
        PostAsInvoiceSalesLine_PT."Line No." := InvoiceLineNo_P;
        PostAsInvoiceSalesLine_PT.Insert(true);

        PostAsInvoiceSalesLine_PT.Validate(Type, SalesLine_PT.Type);
        PostAsInvoiceSalesLine_PT.Validate("No.", SalesLine_PT."No.");
        PostAsInvoiceSalesLine_PT.Validate("Variant Code", SalesLine_PT."Variant Code");
        PostAsInvoiceSalesLine_PT."Is Innercompany Posting" := SalesLine_PT."Is Innercompany Posting";

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order:
                begin
                    PostAsInvoiceSalesLine_PT.Quantity := -QtyToBeShipped;
                    PostAsInvoiceSalesLine_PT."Quantity (Base)" := -QtyToBeShippedBase;
                    PostAsInvoiceSalesLine_PT."Qty. to Ship" := -QtyToBeShipped;
                    PostAsInvoiceSalesLine_PT."Qty. to Ship (Base)" := -QtyToBeShippedBase;
                    PostAsInvoiceSalesLine_PT."Qty. to Invoice" := -QtyToBeInvoiced;
                    PostAsInvoiceSalesLine_PT."Qty. to Invoice (Base)" := -QtyToBeInvoicedBase;
                end;
            SalesHeader_PT."Document Type"::"Return Order":
                begin
                    PostAsInvoiceSalesLine_PT.Quantity := QtyToBeShipped;
                    PostAsInvoiceSalesLine_PT."Quantity (Base)" := QtyToBeShippedBase;
                    PostAsInvoiceSalesLine_PT."Return Qty. to Receive" := QtyToBeShipped;
                    PostAsInvoiceSalesLine_PT."Return Qty. to Receive (Base)" := QtyToBeShippedBase;
                    PostAsInvoiceSalesLine_PT."Qty. to Invoice" := QtyToBeInvoiced;
                    PostAsInvoiceSalesLine_PT."Qty. to Invoice (Base)" := QtyToBeInvoicedBase;
                end;
        end;
        PostAsInvoiceSalesLine_PT.Validate(Quantity);

        PostAsInvoiceSalesLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        //PostAsInvoiceSalesLine_PT.Validate("Unit Price",SalesLine_PT."Unit Price");
        PostAsInvoiceSalesLine_PT.Validate("Line Discount %", SalesLine_PT."Line Discount %");
        PostAsInvoiceSalesLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        PostAsInvoiceSalesLine_PT."Source Type" := Database::"Sales Line";
        PostAsInvoiceSalesLine_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        PostAsInvoiceSalesLine_PT."Source No." := SalesLine_PT."Document No.";
        PostAsInvoiceSalesLine_PT."Source Line No." := SalesLine_PT."Line No.";
        PostAsInvoiceSalesLine_PT.Modify();

        //Einkaufszeilen
        PostAsInvoicePurchLine_PT.Init();
        PostAsInvoicePurchLine_PT."Document Type" := PostAsInvoicePurchHeader_PT."Document Type";
        PostAsInvoicePurchLine_PT."Document No." := PostAsInvoicePurchHeader_PT."No.";
        PostAsInvoicePurchLine_PT."Line No." := InvoiceLineNo_P;
        PostAsInvoicePurchLine_PT.Insert(true);

        PostAsInvoicePurchLine_PT.Validate(Type, SalesLine_PT.Type);
        PostAsInvoicePurchLine_PT.Validate("No.", SalesLine_PT."No.");
        PostAsInvoicePurchLine_PT.Validate("Variant Code", SalesLine_PT."Variant Code");
        PostAsInvoicePurchLine_PT."Is Innercompany Posting" := SalesLine_PT."Is Innercompany Posting";

        case SalesHeader_PT."Document Type" of
            SalesHeader_PT."Document Type"::Order:
                begin
                    PostAsInvoicePurchLine_PT.Quantity := -QtyToBeShipped;
                    PostAsInvoicePurchLine_PT."Quantity (Base)" := -QtyToBeShippedBase;
                    PostAsInvoicePurchLine_PT."Qty. to Receive" := -QtyToBeShipped;
                    PostAsInvoicePurchLine_PT."Qty. to Receive (Base)" := -QtyToBeShippedBase;
                    PostAsInvoicePurchLine_PT."Qty. to Invoice" := -QtyToBeInvoiced;
                    PostAsInvoicePurchLine_PT."Qty. to Invoice (Base)" := -QtyToBeInvoicedBase;
                end;
            SalesHeader_PT."Document Type"::"Return Order":
                begin
                    PostAsInvoicePurchLine_PT.Quantity := QtyToBeShipped;
                    PostAsInvoicePurchLine_PT."Quantity (Base)" := QtyToBeShippedBase;
                    PostAsInvoicePurchLine_PT."Return Qty. to Ship" := QtyToBeShipped;
                    PostAsInvoicePurchLine_PT."Return Qty. to Ship (Base)" := QtyToBeShippedBase;
                    PostAsInvoicePurchLine_PT."Qty. to Invoice" := QtyToBeInvoiced;
                    PostAsInvoicePurchLine_PT."Qty. to Invoice (Base)" := QtyToBeInvoicedBase;
                end;
        end;
        PostAsInvoicePurchLine_PT.Validate(Quantity);

        PostAsInvoicePurchLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        ;
        //PostAsInvoicePurchLine_PT.Validate("Direct Unit Cost",SalesLine_PT."Unit Price");
        PostAsInvoicePurchLine_PT.Validate("Line Discount %", SalesLine_PT."Line Discount %");
        PostAsInvoicePurchLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        PostAsInvoicePurchLine_PT."Source Type" := Database::"Sales Line";
        PostAsInvoicePurchLine_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        PostAsInvoicePurchLine_PT."Source No." := SalesLine_PT."Document No.";
        PostAsInvoicePurchLine_PT."Source Line No." := SalesLine_PT."Line No.";
        PostAsInvoicePurchLine_PT.Modify();

        if Item_LT."No." <> SalesLine_PT."No." then
            Item_LT.Get(SalesLine_PT."No.");

        Item_LT.SetRange("Variant Filter", SalesLine_PT."Variant Code");
        Item_LT.SetRange("Location Filter", SalesHeader_PT."Location Code");  //Abgebender Lagerort bestimmt
        ItemCostManagement_LC.CalculateAverageCost(Item_LT, AVGCost_LCY_L, AVGCost_ACY_L);

        if AVGCost_LCY_L = 0 then
            AVGCost_LCY_L := Item_LT."Last Direct Cost";  //EK Preis aus Artikel

        PostAsInvoicePurchLine_PT.Validate("Direct Unit Cost", AVGCost_LCY_L);
        PostAsInvoicePurchLine_PT.Modify();

        PostAsInvoiceSalesLine_PT.Validate("Unit Price", AVGCost_LCY_L);
        PostAsInvoiceSalesLine_PT.Modify();

        PostAsInvoiceSalesLine_PT.TestField("VAT Calculation Type", PostAsInvoicePurchLine_PT."VAT Calculation Type");
    end;

    [Scope('OnPrem')]
    procedure CheckCustomerAndVendor(var Location_PT: Record Location)
    var
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        MustHaveSameCurrencyCodeErr: Label '%1 %2 and %3 %4 on location %5 must have the same currency code.', Comment = '%1 %2 %3 %4 %5';
        MustBeEmptyErr: Label '%1 on %2 %3 must be empty.', Comment = '%1 %2 %3';
        IsNotAllowedInInnercompanyProcessErr: Label '%1 is not allowed in the innercompany process for Customer %2.', Comment = '%1 %2';
    begin
        Customer_LT.Get(Location_PT."Sell-to Customer No.");
        //Debitor darf keine Kennzeichnung Preise inkl. MwSt. haben
        if Customer_LT."Prices Including VAT" then
            Error(IsNotAllowedInInnercompanyProcessErr, Customer_LT.FieldCaption(Customer_LT."Prices Including VAT"), Customer_LT."No.");

        Vendor_LT.Get(Location_PT."Buy-from Vendor No.");

        if Customer_LT."Currency Code" <> Vendor_LT."Currency Code" then
            Error(MustHaveSameCurrencyCodeErr,
                  Location_PT.FieldCaption("Sell-to Customer No."),
                  Location_PT."Sell-to Customer No.",
                  Location_PT.FieldCaption("Buy-from Vendor No."),
                  Location_PT."Buy-from Vendor No.",
                  Location_PT.Code);

        GeneralLedgerSetup_LT.Get();

        if (Customer_LT."Currency Code" <> '') and (Customer_LT."Currency Code" <> GeneralLedgerSetup_LT."LCY Code") then
            Error(MustBeEmptyErr,
                  Customer_LT.FieldCaption("Currency Code"),
                  Location_PT.FieldCaption("Sell-to Customer No."),
                  Location_PT."Sell-to Customer No.");

        if (Vendor_LT."Currency Code" <> '') and (Vendor_LT."Currency Code" <> GeneralLedgerSetup_LT."LCY Code") then
            Error(MustBeEmptyErr,
                  Vendor_LT.FieldCaption("Currency Code"),
                  Location_PT.FieldCaption("Buy-from Vendor No."),
                  Location_PT."Buy-from Vendor No.");
    end;

    [Scope('OnPrem')]
    procedure SetIsInnerCompanyPostingOnTransferLine(var TransferLine_PT: Record "Transfer Line"; LocationCode_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        if not Location_LT.Get(LocationCode_P) then
            exit;

        if not TransferLine_PT."Is Innercompany Posting" then
            TransferLine_PT."Is Innercompany Posting" := Location_LT."Transfer with Invoice/Cr. Memo";
    end;

    procedure SetIsInnerCompanyTransferOnPurchaseLine(var PurchaseLine_PT: Record "Purchase Line")
    var
        Location_LT: Record Location;
    begin
        // beterna SKe 17.01.2020
        // Set "Is Innercompany Posting"
        if Location_LT.Get(PurchaseLine_PT."Location Code") then
            PurchaseLine_PT."Is Innercompany Posting" := Location_LT."Transfer with Invoice/Cr. Memo";
    end;

    [Scope('OnPrem')]
    procedure SetIsInnerCompanyPostingOnSalesLine(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; WhichLine_P: Option All,One)
    var
        SalesLine_LT: Record "Sales Line";
        Location_LT: Record Location;
    begin
        if SalesHeader_PT."Transfer Customer" and
            Location_LT.Get(SalesHeader_PT."Transfer Cust. Location Code") and
            (Location_LT."Sell-to Customer No." <> '') and
            (Location_LT."Buy-from Vendor No." <> '') then
            case WhichLine_P of
                WhichLine_P::All:
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        if not SalesLine_LT.IsEmpty() then
                            SalesLine_LT.ModifyAll("Is Innercompany Posting", Location_LT."Transfer with Invoice/Cr. Memo");
                    end;
                WhichLine_P::One:
                    SalesLine_PT."Is Innercompany Posting" := Location_LT."Transfer with Invoice/Cr. Memo";
            end
        else
            case WhichLine_P of
                WhichLine_P::All:
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        if not SalesLine_LT.IsEmpty() then
                            SalesLine_LT.ModifyAll("Is Innercompany Posting", false);
                    end;
                WhichLine_P::One:
                    SalesLine_PT."Is Innercompany Posting" := false;
            end;
    end;
}

