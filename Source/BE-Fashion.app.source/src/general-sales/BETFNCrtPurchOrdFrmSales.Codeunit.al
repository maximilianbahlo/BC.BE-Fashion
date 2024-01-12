/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079390 "BET FN Crt Purch Ord Frm Sales"
{
    // beterna DAN 10.08.17 Verhindern mehrfache Erstellung

    TableNo = "Sales Header";

    trigger OnRun()
    begin
        InitProcessing(Rec);
    end;

    procedure InitProcessing(SalesHeader_PT: Record "Sales Header")
    var
        Item_LT: Record Item;
        PurchaseHeader_LT: Record "Purchase Header";
        SalesLine_LT: Record "Sales Line";
        Vendor_LT: Record Vendor;
        Window_L: Dialog;
        Ges_L: Integer;
        i_L: Integer;
        CreateOrdersLbl: Label 'Create Orders';
        HandledLbl: Label 'Handled';
        ItemLbl: Label 'Item';
        NoPurchaseOrderCreatedMsg: Label 'No purchase order created.';
        NoVendorForItemErr: Label 'There is no vendor for item %1. The item is not insert in a purchase order.', Comment = '%1';
        OrdersCreatedMsg: Label 'Orders created.';
        WriteOnOrderLbl: Label 'Write on Order';
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter(Type, '%1', SalesLine_LT.Type::Item);
        if SalesLine_LT.Find('-') then begin
            Window_L.Open(CreateOrdersLbl + '                                  \' +
                          ItemLbl + '            #1########################\' +
                          WriteOnOrderLbl + ' #2########################\' +
                          HandledLbl + '         @3@@@@@@@@@@@@@@@@@@@@@@@@');
            Ges_L := SalesLine_LT.Count();
            i_L := 0;
            repeat
                i_L := i_L + 1;
                Window_L.Update(1, SalesLine_LT."No.");
                if not SalesLine_LT."Drop Shipment" and not
                    (SalesLine_LT."Special Order" and
                    ((SalesLine_LT."Special Order Purch. Line No." <> 0) or
                    (SalesLine_LT."Special Order Purchase No." <> '')))
                then begin      //beterna DAN 10.08.17
                    Item_LT.Reset();
                    Item_LT.Get(SalesLine_LT."No.");
                    if (Item_LT."Vendor No." <> '') and (Vendor_LT.Get(Item_LT."Vendor No.")) then begin
                        if not PurchHeaderExists(Item_LT, PurchaseHeader_LT) then
                            CreateNewPurchHeader(Item_LT, PurchaseHeader_LT, SalesLine_LT);

                        Window_L.Update(2, PurchaseHeader_LT."No.");
                        Window_L.Update(3, Round(i_L / Ges_L * 10000, 1));
                        CreateNewPurchLine(PurchaseHeader_LT, SalesLine_LT);

                    end else
                        Message(NoVendorForItemErr, SalesLine_LT."No.");
                end;                                                                                    //beterna DAN 10.08.17
            until SalesLine_LT.Next() = 0;
            Message(OrdersCreatedMsg);

        end else
            Message(NoPurchaseOrderCreatedMsg);
    end;

    procedure PurchHeaderExists(Item_PT: Record Item; var PurchHeader_PT: Record "Purchase Header"): Boolean
    var
        PurchHeader_LT: Record "Purchase Header";
    begin
        PurchHeader_LT.Reset();
        PurchHeader_LT.SetCurrentKey("Document Type", "Buy-from Vendor No.", "No.");
        PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
        PurchHeader_LT.SetRange("Buy-from Vendor No.", Item_PT."Vendor No.");
        PurchHeader_LT.SetRange("Document Date", WorkDate());                 // Anforderung: mit WorkDate() suchen!
        PurchHeader_LT.SetRange(Status, PurchHeader_LT.Status::Open);       // Status muss offen sein
        if PurchHeader_LT.Find('-') then begin
            PurchHeader_PT := PurchHeader_LT;
            exit(true);
        end else
            exit(false);
    end;

    procedure CreateNewPurchHeader(Item_PT: Record Item; var PurchHeader_PT: Record "Purchase Header"; SalesLine_PT: Record "Sales Line")
    var
        PurchHeader_LT: Record "Purchase Header";
    begin
        PurchHeader_LT.Init();
        PurchHeader_LT.Validate("Document Type", PurchHeader_LT."Document Type"::Order);
        PurchHeader_LT.Insert(true);  //beterna DAN
        PurchHeader_LT.Validate("Document Date", WorkDate());
        PurchHeader_LT.Validate("Expected Receipt Date", WorkDate());
        PurchHeader_LT.Validate("Posting Date", WorkDate());
        PurchHeader_LT.Validate("Buy-from Vendor No.", Item_PT."Vendor No.");
        PurchHeader_LT.Validate("Location Code", SalesLine_PT."Location Code");
        //beterna DAN
        //PurchHeader_LT.Insert(true);

        OnCreateNewPurchHdrOnBeforeModifyPurchHdr(PurchHeader_LT, SalesLine_PT);
        PurchHeader_LT.Modify(true);
        //beterna

        PurchHeader_PT := PurchHeader_LT;
    end;

    procedure CreateNewPurchLine(PurchHeader_PT: Record "Purchase Header"; var SalesLine_PT: Record "Sales Line")
    var
        PurchLine_LT: Record "Purchase Line";
        LineNo_L: Integer;
    begin
        LineNo_L := 0;

        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        if not PurchLine_LT.Find('+') then
            LineNo_L := 10000
        else
            LineNo_L := PurchLine_LT."Line No." + 10000;

        PurchLine_LT.Reset();
        PurchLine_LT.Init();
        PurchLine_LT."Document Type" := PurchLine_LT."Document Type"::Order;
        PurchLine_LT."Document No." := PurchHeader_PT."No.";
        PurchLine_LT."Line No." := LineNo_L;
        PurchLine_LT.Insert(true);

        PurchLine_LT.Validate("Buy-from Vendor No.", PurchHeader_PT."Buy-from Vendor No.");
        PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.Validate("No.", SalesLine_PT."No.");
        PurchLine_LT.Validate("Location Code", SalesLine_PT."Location Code");
        PurchLine_LT.Validate("Variant Code", SalesLine_PT."Variant Code");
        PurchLine_LT.Validate(Quantity, SalesLine_PT.Quantity);

        // Felder von Spezialaufträgen sollten verwendet werden
        PurchLine_LT."Special Order" := true;
        PurchLine_LT."Special Order Sales No." := SalesLine_PT."Document No.";
        PurchLine_LT."Special Order Sales Line No." := SalesLine_PT."Line No.";
        PurchLine_LT.Modify();

        // Felder von Spezialaufträgen sollten verwendet werden
        SalesLine_PT."Special Order" := true;
        SalesLine_PT."Special Order Purchase No." := PurchLine_LT."Document No.";
        SalesLine_PT."Special Order Purch. Line No." := PurchLine_LT."Line No.";
        SalesLine_PT.Modify(true);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateNewPurchHdrOnBeforeModifyPurchHdr(var PurchaseHeader: Record "Purchase Header"; var SalesLine: Record "Sales Line")
    begin
    end;
}

