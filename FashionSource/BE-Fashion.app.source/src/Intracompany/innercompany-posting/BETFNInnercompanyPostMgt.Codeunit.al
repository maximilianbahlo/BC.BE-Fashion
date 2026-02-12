/// <summary>
/// [innercompany-posting]
/// Modules: 
/// </summary>
codeunit 5232606 "BET FN Innercompany Post Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Customer" = r,
                      tabledata "General Ledger Setup" = r,
                      tabledata "Item" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = rmi,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Line" = rmi,
                      tabledata "Transfer Header" = rm,
                      tabledata "Transfer Line" = r,
                      tabledata "Vendor" = r,
                      tabledata Bin = r;

    procedure CheckPostItemShipment(var TransferShipmentHeader_PT: Record "Transfer Shipment Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferShipmentHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."BET FN Post As Sales" then
                IsHandled_P := true;
    end;

    procedure CheckPostItemReceipt(var TransferReceiptHeader_PT: Record "Transfer Receipt Header"; var IsHandled_P: Boolean)
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // Bei Umlagerung mit Rechnung/Gutschrift darf keine Artikelbuchung erfolgen
        if TransferHeader_LT.Get(TransferReceiptHeader_PT."Transfer Order No.") then
            if TransferHeader_LT."BET FN Post As Sales" then
                IsHandled_P := true;
    end;

    procedure CheckAndPostAsSalesShipment(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        Inbound_L: Boolean;
        PostAsSales_L: Boolean;
    begin
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5704 Fkt. OnRun().
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("BET FN Post As Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 0);   //0 = Shipment
        end;
    end;

    procedure CheckAndPostAsSalesReceipt(var TransferHeader_PT: Record "Transfer Header")
    var
        InnercompanyPostingMgt_LC: Codeunit "BET FN Innercompany Post Mgt";
        Inbound_L: Boolean;
        PostAsSales_L: Boolean;
    begin
        // Innercompany Umlagerung mit Rechnung/Gutschrift statt Umlagerungs-Artikelposten. Aus COD5705 Fkt. OnRun().
        PostAsSales_L := InnercompanyPostingMgt_LC.IsSalesNeeded(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        if PostAsSales_L then begin
            TransferHeader_PT.Validate("BET FN Post As Sales", PostAsSales_L);
            TransferHeader_PT.Modify();
            InnercompanyPostingMgt_LC.PostTransferAsInvoiceFromTransferDocument(TransferHeader_PT, Inbound_L, 1);   //1 = Receipt
        end;
    end;

    procedure IsSalesNeeded(TransferHeader_PT: Record "Transfer Header"; var Inbound_P: Boolean; Type_P: Option Shipment,Receipt,WithoutTransit): Boolean
    var
        SourceLocation_LT: Record Location;
        TargetLocation_LT: Record Location;
    begin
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
            Inbound_P := TargetLocation_LT."BET FN Trans With Inv Cr Memo";
            exit(SourceLocation_LT."BET FN Trans With Inv Cr Memo" or TargetLocation_LT."BET FN Trans With Inv Cr Memo");
        end;
    end;

    procedure CheckTransferAsSales(SourceLocation_PT: Record Location; TargetLocation_PT: Record Location): Boolean
    begin

        //es dürfen nicht beide Lagerorte "Transfer with Invoice" haben
        //möglich über Umlagerung, kein Sales
        if (SourceLocation_PT."BET FN Trans With Inv Cr Memo" and TargetLocation_PT."BET FN Trans With Inv Cr Memo") and
          (SourceLocation_PT."Country/Region Code" = TargetLocation_PT."Country/Region Code") then
            exit(false);

        exit(SourceLocation_PT."BET FN Trans With Inv Cr Memo" or TargetLocation_PT."BET FN Trans With Inv Cr Memo");
    end;

    procedure PostTransferAsInvoiceFromTransferDocument(var TransferHeader_PT: Record "Transfer Header"; Inbound_P: Boolean; Type_P: Option Shipment,Receipt,WithoutTransit)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        SourceLocation_LT: Record Location;
        TargetLocation_LT: Record Location;
        TempLocation_LTT: Record Location temporary;
        PostAsInvoicePurchHeader_LT: Record "Purchase Header";
        PostAsInvoicePurchLine_LT: Record "Purchase Line";
        PostAsInvoiceSalesHeader_LT: Record "Sales Header";
        PostAsInvoiceSalesLine_LT: Record "Sales Line";
        TransferLine_LT: Record "Transfer Line";
        BETFNHelpersSetup_LC: Codeunit "BET FN Helpers - Setup";
        BETFNPurchasePostingFuncs: Codeunit "BET FN Purchase Posting Funcs";
        BETFNSalesPostingFunctions: Codeunit "BET FN Sales Posting Functions";
        ItemCostManagement_LC: Codeunit ItemCostManagement;
        AVGCost_ACY_L: Decimal;
        AVGCost_LCY_L: Decimal;
        NextLineNo_L: Integer;
        NoAverageCostFoundErr: Label 'No average cost found for item %1.', Comment = '%1';
    begin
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
            TargetLocation_LT.TestField("BET FN Buying From Vendor No");
            TargetLocation_LT.TestField("BET FN Sell To Customer No");
            TempLocation_LTT := TargetLocation_LT;
        end else begin
            SourceLocation_LT.TestField("BET FN Buying From Vendor No");
            SourceLocation_LT.TestField("BET FN Sell To Customer No");
            TempLocation_LTT := SourceLocation_LT;
            TransferHeader_PT.TestField("BET FN Return Reason Code");
        end;

        CheckCustomerAndVendor(TempLocation_LTT);

        if (TargetLocation_LT."BET FN Trans With Inv Cr Memo" or SourceLocation_LT."BET FN Trans With Inv Cr Memo") then begin
            TransferLine_LT.Reset();
            TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
            TransferLine_LT.SetFilter(TransferLine_LT."Qty. to Ship", '>%1', 0);
            if TransferLine_LT.FindSet(true) then begin
                //Verkaufskopf Rechnung/Gutschrift
                PostAsInvoiceSalesHeader_LT.Init();

                if Inbound_P then
                    PostAsInvoiceSalesHeader_LT."Document Type" := PostAsInvoiceSalesHeader_LT."Document Type"::Invoice
                else
                    PostAsInvoiceSalesHeader_LT."Document Type" := PostAsInvoiceSalesHeader_LT."Document Type"::"Credit Memo";

                PostAsInvoiceSalesHeader_LT.Insert(true);

                PostAsInvoiceSalesHeader_LT.Validate("Sell-to Customer No.", TempLocation_LTT."BET FN Sell To Customer No");
                PostAsInvoiceSalesHeader_LT."Your Reference" := TransferHeader_PT."No.";

                PostAsInvoiceSalesHeader_LT.Validate("Order Date", TransferHeader_PT."Posting Date");
                PostAsInvoiceSalesHeader_LT.Validate("Posting Date", TransferHeader_PT."Posting Date");
                PostAsInvoiceSalesHeader_LT.Validate("Shipment Date", TransferHeader_PT."Posting Date");

                if not Inbound_P then
                    PostAsInvoiceSalesHeader_LT.Validate("Location Code", TargetLocation_LT.Code)
                else
                    PostAsInvoiceSalesHeader_LT.Validate("Location Code", SourceLocation_LT.Code);

                PostAsInvoiceSalesHeader_LT."BET FN Transfer Order No" := TransferHeader_PT."No.";
                if TransferHeader_PT."BET FN Source Type" = Database::"BET FN Component Providing Hdr" then
                    PostAsInvoiceSalesHeader_LT."BET FN Component Prov Doc No" := TransferHeader_PT."No.";

                PostAsInvoiceSalesHeader_LT."BET FN Source Type" := Database::"Transfer Header";
                PostAsInvoiceSalesHeader_LT."BET FN Source No" := TransferHeader_PT."No.";

                PostAsInvoiceSalesHeader_LT.Modify();

                //Einkaufskopf Rechnung/Gutschrift
                PostAsInvoicePurchHeader_LT.Init();

                if Inbound_P then
                    PostAsInvoicePurchHeader_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type"::Invoice
                else
                    PostAsInvoicePurchHeader_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type"::"Credit Memo";

                PostAsInvoicePurchHeader_LT."Vendor Invoice No." := PostAsInvoiceSalesHeader_LT."No.";
                PostAsInvoicePurchHeader_LT.Insert(true);

                PostAsInvoicePurchHeader_LT.Validate("Buy-from Vendor No.", TempLocation_LTT."BET FN Buying From Vendor No");
                PostAsInvoicePurchHeader_LT."Your Reference" := TransferHeader_PT."No.";
                PostAsInvoicePurchHeader_LT.Validate("Order Date", TransferHeader_PT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Posting Date", TransferHeader_PT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Document Date", PostAsInvoicePurchHeader_LT."Posting Date");
                PostAsInvoicePurchHeader_LT.Validate("Expected Receipt Date", TransferHeader_PT."Posting Date");

                if not Inbound_P then
                    PostAsInvoicePurchHeader_LT.Validate("Location Code", SourceLocation_LT.Code)
                else
                    PostAsInvoicePurchHeader_LT.Validate("Location Code", TargetLocation_LT.Code);

                PostAsInvoicePurchHeader_LT."BET FN Transfer Order No" := TransferHeader_PT."No.";
                if TransferHeader_PT."BET FN Source Type" = Database::"BET FN Component Providing Hdr" then
                    PostAsInvoicePurchHeader_LT."BET FN Component Prov Doc No" := TransferHeader_PT."BET FN Source No";

                if PostAsInvoicePurchHeader_LT."Document Type" = PostAsInvoicePurchHeader_LT."Document Type"::"Credit Memo" then
                    PostAsInvoicePurchHeader_LT."Vendor Cr. Memo No." := PostAsInvoiceSalesHeader_LT."No.";

                PostAsInvoicePurchHeader_LT."BET FN Source Type" := Database::"Transfer Header";
                PostAsInvoicePurchHeader_LT."BET FN Source No" := TransferHeader_PT."No.";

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
                    PostAsInvoiceSalesLine_LT."BET FN Is Innercompany Posting" := TransferLine_LT."BET FN Is Innercompany Posting";
                    PostAsInvoiceSalesLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
                    PostAsInvoiceSalesLine_LT.Validate(Quantity, TransferLine_LT."Qty. to Ship");
                    if TransferLine_LT."BET FN Source Type" = Database::"BET FN Component Providing Ln" then begin
                        PostAsInvoiceSalesLine_LT."BET FN Component Prov Doc No" := TransferLine_LT."BET FN Source No";
                        PostAsInvoiceSalesLine_LT."BET FN Component Prov Line No" := TransferLine_LT."BET FN Source Line No";
                    end;

                    //Einkaufszeilen
                    PostAsInvoicePurchLine_LT.Init();
                    PostAsInvoicePurchLine_LT."Document Type" := PostAsInvoicePurchHeader_LT."Document Type";
                    PostAsInvoicePurchLine_LT."Document No." := PostAsInvoicePurchHeader_LT."No.";
                    PostAsInvoicePurchLine_LT."Line No." := NextLineNo_L;
                    PostAsInvoicePurchLine_LT.Insert(true);

                    PostAsInvoicePurchLine_LT.Validate(Type, PostAsInvoicePurchLine_LT.Type::Item);
                    PostAsInvoicePurchLine_LT.Validate("No.", TransferLine_LT."Item No.");
                    PostAsInvoicePurchLine_LT."BET FN Is Innercompany Posting" := TransferLine_LT."BET FN Is Innercompany Posting";
                    PostAsInvoicePurchLine_LT.Validate("Variant Code", TransferLine_LT."Variant Code");
                    PostAsInvoicePurchLine_LT.Validate(Quantity, PostAsInvoiceSalesLine_LT.Quantity);

                    //Reklamationsgründe validieren, wenn notwendig und vorhanden
                    if (PostAsInvoiceSalesHeader_LT."Document Type" = PostAsInvoiceSalesHeader_LT."Document Type"::"Credit Memo") and
                       (TransferHeader_PT."BET FN Return Reason Code" <> '') then begin
                        PostAsInvoicePurchLine_LT.Validate("Return Reason Code", TransferHeader_PT."BET FN Return Reason Code");
                        PostAsInvoiceSalesLine_LT.Validate("Return Reason Code", TransferHeader_PT."BET FN Return Reason Code");
                    end;
                    if TransferLine_LT."BET FN Source Type" = Database::"BET FN Component Providing Ln" then begin
                        PostAsInvoicePurchLine_LT."BET FN Component Prov Doc No" := TransferLine_LT."BET FN Source No";
                        PostAsInvoicePurchLine_LT."BET FN Component Prov Line No" := TransferLine_LT."BET FN Source Line No";
                    end;

                    if Item_LT."No." <> TransferLine_LT."Item No." then
                        Item_LT.Get(TransferLine_LT."Item No.");

                    Item_LT.SetRange("Variant Filter", TransferLine_LT."Variant Code");
                    Item_LT.SetRange("Location Filter", TransferLine_LT."Transfer-from Code");  //Abgebender Lagerort bestimmt
                    ItemCostManagement_LC.CalculateAverageCost(Item_LT, AVGCost_LCY_L, AVGCost_ACY_L);

                    if AVGCost_LCY_L = 0 then
                        AVGCost_LCY_L := Item_LT."Last Direct Cost";  //EK Preis aus Artikel

                    // AVGCost_LCY_L darf nicht 0 sein, da die Verkaufsrechnung sonst nicht freigegeben werden kann
                    BETFNHelpersSetup_LC.GetFashionSetup(FashionSetup_LT);
                    if FashionSetup_LT."Check Sales Doc. Unit Price" and (AVGCost_LCY_L = 0) then
                        Error(NoAverageCostFoundErr, Item_LT."No.");

                    PostAsInvoicePurchLine_LT.Validate("Direct Unit Cost", AVGCost_LCY_L);
                    PostAsInvoicePurchLine_LT.Modify();

                    PostAsInvoiceSalesLine_LT.Validate("Unit Price", AVGCost_LCY_L);
                    PostAsInvoiceSalesLine_LT.Modify();

                    PostAsInvoiceSalesLine_LT.TestField("VAT Calculation Type", PostAsInvoicePurchLine_LT."VAT Calculation Type");
                until TransferLine_LT.Next() = 0;

                Clear(BETFNSalesPostingFunctions);
                BETFNSalesPostingFunctions.CallSalesPostWithSupressedCommit(PostAsInvoiceSalesHeader_LT);

                Clear(BETFNPurchasePostingFuncs);
                BETFNPurchasePostingFuncs.CallPurchPostWithSupressedCommit(PostAsInvoicePurchHeader_LT);
            end;
        end;
    end;

    procedure PostTransferAsInvoiceFromSalesDocument(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; QtyToBeShipped: Decimal; QtyToBeShippedBase: Decimal; QtyToBeInvoiced: Decimal; QtyToBeInvoicedBase: Decimal; var HeaderCreated_P: Boolean; var InvoiceLineNo_P: Integer; var PostAsInvoiceSalesHeader_PT: Record "Sales Header"; var PostAsInvoiceSalesLine_PT: Record "Sales Line"; var PostAsInvoicePurchHeader_PT: Record "Purchase Header"; var PostAsInvoicePurchLine_PT: Record "Purchase Line")
    var
        Item_LT: Record Item;
        Location_LT: Record Location;
        ItemCostManagement_LC: Codeunit ItemCostManagement;
        AVGCost_ACY_L: Decimal;
        AVGCost_LCY_L: Decimal;
    begin
        //Erstelle Köpfe
        if not HeaderCreated_P then begin
            Location_LT.Get(SalesHeader_PT."BET FN Transfer Cust Loc Code");
            Location_LT.TestField("BET FN Buying From Vendor No");
            Location_LT.TestField("BET FN Sell To Customer No");

            CheckCustomerAndVendor(Location_LT);

            //Verkaufskopf Rechnung/Gutschrift
            PostAsInvoiceSalesHeader_PT.Init();
            if SalesHeader_PT."Document Type" = SalesHeader_PT."Document Type"::Order then
                PostAsInvoiceSalesHeader_PT."Document Type" := PostAsInvoiceSalesHeader_PT."Document Type"::Invoice
            else
                PostAsInvoiceSalesHeader_PT."Document Type" := PostAsInvoiceSalesHeader_PT."Document Type"::"Credit Memo";
            PostAsInvoiceSalesHeader_PT.Insert(true);

            PostAsInvoiceSalesHeader_PT.Validate("Sell-to Customer No.", Location_LT."BET FN Sell To Customer No");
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
            PostAsInvoiceSalesHeader_PT."BET FN Source Type" := Database::"Sales Header";
            PostAsInvoiceSalesHeader_PT."BET FN Source Subtype" := SalesHeader_PT."Document Type".AsInteger();
            PostAsInvoiceSalesHeader_PT."BET FN Source No" := SalesHeader_PT."No.";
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

            PostAsInvoicePurchHeader_PT.Validate("Buy-from Vendor No.", Location_LT."BET FN Buying From Vendor No");
            PostAsInvoicePurchHeader_PT."Your Reference" := SalesHeader_PT."No.";
            PostAsInvoicePurchHeader_PT.Validate("Order Date", SalesHeader_PT."Posting Date");
            PostAsInvoicePurchHeader_PT.Validate("Posting Date", SalesHeader_PT."Posting Date");
            PostAsInvoicePurchHeader_PT.Validate("Document Date", PostAsInvoicePurchHeader_PT."Posting Date");

            PostAsInvoicePurchHeader_PT.Validate("Expected Receipt Date", SalesHeader_PT."Shipment Date");
            PostAsInvoicePurchHeader_PT.Validate("Currency Code", SalesHeader_PT."Currency Code");
            PostAsInvoicePurchHeader_PT.Validate("Location Code", SalesHeader_PT."BET FN Transfer Cust Loc Code");

            PostAsInvoicePurchHeader_PT."BET FN Source Type" := Database::"Sales Header";
            PostAsInvoicePurchHeader_PT."BET FN Source Subtype" := SalesHeader_PT."Document Type".AsInteger();
            PostAsInvoicePurchHeader_PT."BET FN Source No" := SalesHeader_PT."No.";
            OnPostTransferAsInvoiceFromSalesDocumentBeforeModifyPostAsInvoicePurchHeader(SalesHeader_PT, SalesLine_PT, PostAsInvoicePurchHeader_PT, Location_LT);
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
        PostAsInvoiceSalesLine_PT."BET FN Is Innercompany Posting" := SalesLine_PT."BET FN Is Innercompany Posting";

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

        // Geänderte Lagerorte und ggf. Lagerplätze berücksichtigen
        PostAsInvoiceSalesLine_PT.Validate("Location Code", SalesLine_PT."Location Code");
        if SalesLine_PT."Bin Code" <> '' then
            PostAsInvoiceSalesLine_PT.Validate("Bin Code", SalesLine_PT."Bin Code");

        PostAsInvoiceSalesLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        //PostAsInvoiceSalesLine_PT.Validate("Unit Price",SalesLine_PT."Unit Price");
        PostAsInvoiceSalesLine_PT.Validate("Line Discount %", SalesLine_PT."Line Discount %");
        PostAsInvoiceSalesLine_PT."Return Reason Code" := SalesLine_PT."Return Reason Code";
        PostAsInvoiceSalesLine_PT."BET FN Source Type" := Database::"Sales Line";
        PostAsInvoiceSalesLine_PT."BET FN Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        PostAsInvoiceSalesLine_PT."BET FN Source No" := SalesLine_PT."Document No.";
        PostAsInvoiceSalesLine_PT."BET FN Source Line No" := SalesLine_PT."Line No.";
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
        PostAsInvoicePurchLine_PT."BET FN Is Innercompany Posting" := SalesLine_PT."BET FN Is Innercompany Posting";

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
        PostAsInvoicePurchLine_PT."BET FN Source Type" := Database::"Sales Line";
        PostAsInvoicePurchLine_PT."BET FN Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        PostAsInvoicePurchLine_PT."BET FN Source No" := SalesLine_PT."Document No.";
        PostAsInvoicePurchLine_PT."BET FN Source Line No" := SalesLine_PT."Line No.";
        PostAsInvoicePurchLine_PT.Modify();

        if Item_LT."No." <> SalesLine_PT."No." then
            Item_LT.Get(SalesLine_PT."No.");

        if Item_LT."Cost is Adjusted" and (PostAsInvoiceSalesLine_PT."Unit Cost (LCY)" = 0) then begin
            Item_LT.SetRange("Variant Filter", SalesLine_PT."Variant Code");
            Item_LT.SetRange("Location Filter", SalesHeader_PT."Location Code");  //Abgebender Lagerort bestimmt
            ItemCostManagement_LC.CalculateAverageCost(Item_LT, AVGCost_LCY_L, AVGCost_ACY_L);
        end else
            AVGCost_LCY_L := PostAsInvoiceSalesLine_PT."Unit Cost (LCY)";

        if AVGCost_LCY_L = 0 then
            AVGCost_LCY_L := Item_LT."Last Direct Cost";  //EK Preis aus Artikel

        PostAsInvoicePurchLine_PT.Validate("Direct Unit Cost", AVGCost_LCY_L);
        PostAsInvoicePurchLine_PT.Modify();

        PostAsInvoiceSalesLine_PT.Validate("Unit Price", AVGCost_LCY_L);
        PostAsInvoiceSalesLine_PT.Modify();

        PostAsInvoiceSalesLine_PT.TestField("VAT Calculation Type", PostAsInvoicePurchLine_PT."VAT Calculation Type");
    end;

    procedure CheckCustomerAndVendor(var Location_PT: Record Location)
    var
        Customer_LT: Record Customer;
        GeneralLedgerSetup_LT: Record "General Ledger Setup";
        Vendor_LT: Record Vendor;
        IsNotAllowedInInnercompanyProcessErr: Label '%1 is not allowed in the innercompany process for Customer %2.', Comment = '%1 %2';
        MustBeEmptyErr: Label '%1 on %2 %3 must be empty.', Comment = '%1 %2 %3';
        MustHaveSameCurrencyCodeErr: Label '%1 %2 and %3 %4 on location %5 must have the same currency code.', Comment = '%1 %2 %3 %4 %5';
    begin
        Customer_LT.Get(Location_PT."BET FN Sell To Customer No");
        //Debitor darf keine Kennzeichnung Preise inkl. MwSt. haben
        if Customer_LT."Prices Including VAT" then
            Error(IsNotAllowedInInnercompanyProcessErr, Customer_LT.FieldCaption(Customer_LT."Prices Including VAT"), Customer_LT."No.");

        Vendor_LT.Get(Location_PT."BET FN Buying From Vendor No");

        if Customer_LT."Currency Code" <> Vendor_LT."Currency Code" then
            Error(MustHaveSameCurrencyCodeErr,
                  Location_PT.FieldCaption("BET FN Sell To Customer No"),
                  Location_PT."BET FN Sell To Customer No",
                  Location_PT.FieldCaption("BET FN Buying From Vendor No"),
                  Location_PT."BET FN Buying From Vendor No",
                  Location_PT.Code);

        GeneralLedgerSetup_LT.Get();

        if (Customer_LT."Currency Code" <> '') and (Customer_LT."Currency Code" <> GeneralLedgerSetup_LT."LCY Code") then
            Error(MustBeEmptyErr,
                  Customer_LT.FieldCaption("Currency Code"),
                  Location_PT.FieldCaption("BET FN Sell To Customer No"),
                  Location_PT."BET FN Sell To Customer No");

        if (Vendor_LT."Currency Code" <> '') and (Vendor_LT."Currency Code" <> GeneralLedgerSetup_LT."LCY Code") then
            Error(MustBeEmptyErr,
                  Vendor_LT.FieldCaption("Currency Code"),
                  Location_PT.FieldCaption("BET FN Buying From Vendor No"),
                  Location_PT."BET FN Buying From Vendor No");
    end;

    procedure SetIsInnerCompanyPostingOnTransferLine(var TransferLine_PT: Record "Transfer Line"; LocationCode_P: Code[10])
    var
        Location_LT: Record Location;
    begin
        if not Location_LT.Get(LocationCode_P) then
            exit;

        if not TransferLine_PT."BET FN Is Innercompany Posting" then
            TransferLine_PT."BET FN Is Innercompany Posting" := Location_LT."BET FN Trans With Inv Cr Memo";
    end;

    procedure SetIsInnerCompanyTransferOnPurchaseLine(var PurchaseLine_PT: Record "Purchase Line")
    var
        Location_LT: Record Location;
    begin
        // Set "Is Innercompany Posting"
        if Location_LT.Get(PurchaseLine_PT."Location Code") then
            PurchaseLine_PT."BET FN Is Innercompany Posting" := Location_LT."BET FN Trans With Inv Cr Memo";
    end;

    procedure SetIsInnerCompanyPostingOnSalesLine(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; WhichLine_P: Option All,One)
    var
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
    begin
        if SalesHeader_PT."BET FN Transfer Customer" and
            Location_LT.Get(SalesHeader_PT."BET FN Transfer Cust Loc Code") and
            (Location_LT."BET FN Sell To Customer No" <> '') and
            (Location_LT."BET FN Buying From Vendor No" <> '') then
            case WhichLine_P of
                WhichLine_P::All:
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
                        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
                        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        if not SalesLine_LT.IsEmpty() then
                            SalesLine_LT.ModifyAll("BET FN Is Innercompany Posting", Location_LT."BET FN Trans With Inv Cr Memo");
                    end;
                WhichLine_P::One:
                    SalesLine_PT."BET FN Is Innercompany Posting" := Location_LT."BET FN Trans With Inv Cr Memo";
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
                            SalesLine_LT.ModifyAll("BET FN Is Innercompany Posting", false);
                    end;
                WhichLine_P::One:
                    SalesLine_PT."BET FN Is Innercompany Posting" := false;
            end;
    end;

    /// <summary>
    /// Innercompany-Handling bei Gesteuerter Einlag. u. Kommissionierung. Bin Code soll von Verkaufsauftragszeile auf Rechnungszeile übernommen werden
    /// Buchung der Lagerplatzposten erfolgt dadurch durch die VK-Rechnung, welche ansonsten den Ausgleichsstellplatz bebuchen würde.
    /// </summary>
    /// <param name="WarehouseJournalLine"></param>
    /// <param name="ItemJournalLine"></param>
    /// <param name="Location"></param>
    /// <param name="Bin"></param>
    procedure SetBinOnSalesInvoiceLine(var WarehouseJournalLine: Record "Warehouse Journal Line"; ItemJournalLine: Record "Item Journal Line"; Location: Record Location; Bin: Record Bin)
    begin
        // ItemJournalLine."Document Type" = Sales Invoice wenn SalesReceivablesSetup."Shipment on Invoice" = false
        // ItemJournalLine."Document Type" = Sales Shipment wenn SalesReceivablesSetup."Shipment on Invoice" = true
        if Location."Bin Mandatory" and ItemJournalLine."BET FN Is Innercompany Posting" then begin
            Bin.Get(ItemJournalLine."Location Code", ItemJournalLine."Bin Code");
            WarehouseJournalLine."From Bin Code" := Bin.Code;
            WarehouseJournalLine."From Zone Code" := Bin."Zone Code";
            WarehouseJournalLine."From Bin Type Code" := Bin."Bin Type Code";
        end;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnPostTransferAsInvoiceFromSalesDocumentBeforeModifyPostAsInvoicePurchHeader(SalesHeader_PT: Record "Sales Header"; SalesLine_PT: Record "Sales Line"; var PostAsInvoicePurchHeader_PT: Record "Purchase Header"; Location_PT: Record Location)
    begin
    end;
}

