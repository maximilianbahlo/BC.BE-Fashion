/// <summary>
/// [general-purchase]
/// Modules: 
/// </summary>
report 5079411 "BET FN Whse Rcpt Not Ordrd Pos"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Whs.Rec. Ins. not Ordered Pos.';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Colours Assigned" = r,
        tabledata "BET FN Advice Header" = r,
        tabledata "BET FN Advice Line" = rim,
        tabledata "Purchase Header" = r,
        tabledata "Purchase Line" = rmi,
        tabledata "Posted Whse. Receipt Line" = rim,
        tabledata "Warehouse Receipt Header" = rm,
        tabledata "Warehouse Receipt Line" = rm;

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field("Item No."; ItemNo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item No.';
                        ToolTip = 'Specifies the Item No.';
                        Editable = false;
                    }
                    field("Vendor Item No."; VendorItemNo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor Item No.';
                        ToolTip = 'Specifies the Vendor Item No.';
                        Editable = false;
                    }
                    field("Item Description"; ItemDescription_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Item Description';
                        ToolTip = 'Specifies the Item Description.';
                        Editable = false;
                    }
                    field(Vendor; Vendor_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Vendor';
                        ToolTip = 'Specifies the Vendor.';
                        Editable = false;
                    }
                    field("Order No."; OrderNo_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Purchase Order No./Advice No.';
                        ToolTip = 'Specifies the Purchase Order No. or Advice No.';
                        Editable = not IsAdvice;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchHeader_LT: Record "Purchase Header";
                        begin
                            if IsAdvice then
                                exit;

                            OrderNo_G := '';

                            PurchHeader_LT.Reset();
                            PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
                            PurchHeader_LT.SetRange("Buy-from Vendor No.", Vendor_G);
                            if Page.RunModal(0, PurchHeader_LT) = Action::LookupOK then
                                OrderNo_G := PurchHeader_LT."No.";
                        end;
                    }
                    field(Colour; Colour_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Colour Code';
                        ToolTip = 'Specifies the Colour.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ColoursAss_LT: Record "BET FN Colours Assigned";
                        begin
                            ColoursAss_LT.Reset();
                            ColoursAss_LT.SetRange("Item No.", ItemNo_G);
                            if Page.RunModal(0, ColoursAss_LT) = Action::LookupOK then
                                Colour_G := ColoursAss_LT."Colour Code";
                        end;
                    }
                    field("Size Run"; SizeRun_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Size Run Code';
                        ToolTip = 'Specifies the Size Run.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SizeRunsAss_LT: Record "BET FN Size Runs Assigned";
                        begin
                            SizeRunsAss_LT.Reset();
                            SizeRunsAss_LT.SetRange("Item No.", ItemNo_G);
                            if Page.RunModal(0, SizeRunsAss_LT) = Action::LookupOK then
                                SizeRun_G := SizeRunsAss_LT."Size Run";
                        end;
                    }
                    field(Size; Size_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Size Code';
                        ToolTip = 'Specifies the Size.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            SizesAss_LT: Record "BET FN Sizes Assigned";
                        begin
                            SizesAss_LT.Reset();
                            SizesAss_LT.SetRange("Size Run", SizeRun_G);
                            if Page.RunModal(0, SizesAss_LT) = Action::LookupOK then
                                Size_G := SizesAss_LT.Size;
                        end;
                    }
                    field(Quantity; Quantity_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Quantity';
                        DecimalPlaces = 0 : 2;
                        MinValue = 0;
                        ToolTip = 'Specifies the Quantity.';
                    }
                    field("Purch. Price"; PurchPrice_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Direct Unit Cost';
                        MinValue = 0;
                        ToolTip = 'Specifies the Direct Unit Cost.';
                    }
                    field("Gross Sales Price"; GrossSalesPrice_G)
                    {
                        ApplicationArea = All;
                        Caption = 'Gross Sales Price';
                        MinValue = 0;
                        ToolTip = 'Specifies the Gross Sales Price.';
                    }
                }
            }
        }
    }

    trigger OnPostReport()
    begin
        if IsAdvice then
            InsertNewAdviceLine()
        else
            InsertNewOrderLine();
    end;

    var
        WhsRecLine_GT: Record "Warehouse Receipt Line";
        Size_G: Code[10];
        SizeRun_G: Code[10];
        ItemNo_G: Code[20];
        OrderNo_G: Code[20];
        Vendor_G: Code[20];
        Colour_G: Code[35];
        VendorItemNo_G: Code[35];
        GrossSalesPrice_G: Decimal;
        PurchPrice_G: Decimal;
        Quantity_G: Decimal;
        ItemDescription_G: Text[100];
        IsAdvice: Boolean;

    procedure GetWhsReceiptLine(WhsRecLine_PT: Record "Warehouse Receipt Line")
    var
        AdviceLine: Record "BET FN Advice Line";
        AdviceHeader: Record "BET FN Advice Header";
        PurchaseLine: Record "Purchase Line";
        PurchHeader: Record "Purchase Header";
    begin
        Clear(WhsRecLine_GT);
        PurchPrice_G := 0;
        GrossSalesPrice_G := 0;
        WhsRecLine_GT := WhsRecLine_PT;
        ItemNo_G := WhsRecLine_GT."Item No.";
        VendorItemNo_G := WhsRecLine_GT."BET FN Vendor No";
        ItemDescription_G := CopyStr(WhsRecLine_GT.Description, 1, 100);
        OrderNo_G := WhsRecLine_GT."Source No.";
        SizeRun_G := WhsRecLine_GT."BET FN Size Run";
        Colour_G := WhsRecLine_GT."BET FN Colour";

        IsAdvice := WhsRecLine_GT."Source Type" = Database::"BET FN Advice Line";
        if IsAdvice then begin
            AdviceHeader.Get(WhsRecLine_PT."Source No.");
            Vendor_G := AdviceHeader."Buy-from Vendor No.";
            AdviceLine.Get(WhsRecLine_PT."Source No.", WhsRecLine_PT."Source Line No.");
            if PurchaseLine.Get(PurchaseLine."Document Type"::Order, AdviceLine."Source No.", AdviceLine."Source Line No.") then begin
                PurchPrice_G := PurchaseLine."Direct Unit Cost";
                GrossSalesPrice_G := PurchaseLine."BET FN Gross Sales Price LCY";
            end;
        end else begin
            PurchHeader.Get(PurchHeader."Document Type"::Order, WhsRecLine_PT."Source No.");
            Vendor_G := PurchHeader."Buy-from Vendor No.";
        end;
    end;

    local procedure InsertNewAdviceLine()
    var
        AdviceLine: Record "BET FN Advice Line";
        NewAdviceLine: Record "BET FN Advice Line";
        PurchaseLine: Record "Purchase Line";
        NewPurchaseLine: Record "Purchase Line";
        PostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        NewPostedWhseReceiptLine: Record "Posted Whse. Receipt Line";
        WhsRecHeader: Record "Warehouse Receipt Header";
        WhsRecLine: Record "Warehouse Receipt Line";
        AdviceMgt: Codeunit "BET FN Advice Mgt";
        WhseCrtSrcDocAdvc: Codeunit "BET FN Whse Crt Src Doc Advc";
        DeclareAdviceLineDataErr: Label 'You have to declare Size Run, Size, Colour and Quantity.';
        AdviceReceiptLineNotCreatedErr: Label 'The warehouse receipt line for the new advice line could not be created.';
    begin
        if (SizeRun_G = '') or
           (Size_G = '') or
           (Colour_G = '') or
           (Quantity_G = 0)
        then
            Error(DeclareAdviceLineDataErr);

        WhsRecHeader.Get(WhsRecLine_GT."No.");
        AdviceLine.Get(WhsRecLine_GT."Source No.", WhsRecLine_GT."Source Line No.");
        PurchaseLine.Get(PurchaseLine."Document Type"::Order, AdviceLine."Source No.", AdviceLine."Source Line No.");
        PostedWhseReceiptLine.Get(AdviceLine."Posted Whse. Receipt No.", AdviceLine."Posted Whse. Receipt Line No.");
        OrderNo_G := PurchaseLine."Document No.";
        CreatePurchaseLine(false, NewPurchaseLine);
        CreateNotOrderedPostedWhseReceiptLine(PostedWhseReceiptLine, NewPurchaseLine, NewPostedWhseReceiptLine);
        AdviceMgt.CreateNotOrderedLine(AdviceLine, NewPurchaseLine, Quantity_G, NewAdviceLine);
        NewAdviceLine."Posted Whse. Receipt No." := NewPostedWhseReceiptLine."No.";
        NewAdviceLine."Posted Whse. Receipt Line No." := NewPostedWhseReceiptLine."Line No.";
        NewAdviceLine."Source No." := NewPurchaseLine."Document No.";
        NewAdviceLine."Source Line No." := NewPurchaseLine."Line No.";
        NewAdviceLine.Modify();

        WhseCrtSrcDocAdvc.AdviceLine2ReceiptLine_FN(WhsRecHeader, NewAdviceLine);

        WhsRecLine.Reset();
        WhsRecLine.SetRange("No.", WhsRecLine_GT."No.");
        WhsRecLine.SetRange("Source Type", Database::"BET FN Advice Line");
        WhsRecLine.SetRange("Source No.", NewAdviceLine."Document No.");
        WhsRecLine.SetRange("Source Line No.", NewAdviceLine."Line No.");
        if not WhsRecLine.FindFirst() then
            Error(AdviceReceiptLineNotCreatedErr);
        WhsRecLine.Validate("Qty. to Receive", Quantity_G);
        WhsRecLine.Modify();
    end;

    procedure InsertNewOrderLine()
    var
        CreatedPurchaseLine: Record "Purchase Line";
    begin
        CreatePurchaseLine(true, CreatedPurchaseLine);
    end;

    local procedure CreatePurchaseLine(CreateWarehouseReceiptLine: Boolean; var CreatedPurchaseLine: Record "Purchase Line")
    var
        PurchaseHeader: Record "Purchase Header";
        WhsRecHeader: Record "Warehouse Receipt Header";
        WhsRecLine: Record "Warehouse Receipt Line";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        ReleasePurchaseDocument: Codeunit "Release Purchase Document";
        DocumentWasReleased: Boolean;
        LineNo: Integer;
        Window: Dialog;
        InsertNewLineLbl: Label 'Insert new Line.';
        DeclareOrderNoSizeRunErr: Label 'You have to declare Order No., Size Run, Size, Colour, Quantity, Unit Cost and Sales Price.';
    begin
        if (SizeRun_G = '') or
           (Size_G = '') or
           (Colour_G = '') or
           (Quantity_G = 0) or
           (OrderNo_G = '') or
              (PurchPrice_G = 0) or
              (GrossSalesPrice_G = 0)
        then
            Error(DeclareOrderNoSizeRunErr);

        WhsRecHeader.Get(WhsRecLine_GT."No.");
        WhsRecHeader.TestField("Location Code");
        PurchaseHeader.Get(PurchaseHeader."Document Type"::Order, OrderNo_G);
        if PurchaseHeader.Status = PurchaseHeader.Status::Released then begin
            DocumentWasReleased := true;
            ReleasePurchaseDocument.Reopen(PurchaseHeader);
        end;

        CreatedPurchaseLine.Reset();
        CreatedPurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        CreatedPurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if CreatedPurchaseLine.FindLast() then
            LineNo := CreatedPurchaseLine."Line No.";

        CreatedPurchaseLine.Init();
        CreatedPurchaseLine."Document Type" := PurchaseHeader."Document Type";
        CreatedPurchaseLine."Document No." := PurchaseHeader."No.";
        CreatedPurchaseLine."Line No." := LineNo + 10000;
        CreatedPurchaseLine.Insert(true);
        CreatedPurchaseLine.Validate(Type, CreatedPurchaseLine.Type::Item);
        CreatedPurchaseLine.Validate("No.", ItemNo_G);
        CreatedPurchaseLine.Validate("Location Code", WhsRecHeader."Location Code");
        CreatedPurchaseLine."BET FN Size Run" := SizeRun_G;
        CreatedPurchaseLine."BET FN Size" := Size_G;
        CreatedPurchaseLine.Validate("BET FN Colour", Colour_G);
        CreatedPurchaseLine.Validate("Direct Unit Cost", PurchPrice_G);
        CreatedPurchaseLine.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice_G);
        CreatedPurchaseLine.Modify();

        if DocumentWasReleased then
            ReleasePurchaseDocument.Run(PurchaseHeader);

        if CreateWarehouseReceiptLine then begin
            Window.Open(InsertNewLineLbl);
            PurchasesWarehouseMgt.PurchLine2ReceiptLine(WhsRecHeader, CreatedPurchaseLine);
            WhsRecLine.Reset();
            WhsRecLine.SetRange("No.", WhsRecLine_GT."No.");
            WhsRecLine.FindLast();
            WhsRecHeader."BET FN Allowance Overship" := true;
            WhsRecHeader.Modify();
            WhsRecLine.Validate("BET FN Colour");
            WhsRecLine.Validate("Qty. to Receive", Quantity_G);
            WhsRecLine.Modify();
            Window.Close();
        end;
    end;

    local procedure CreateNotOrderedPostedWhseReceiptLine(SourcePostedWhseReceiptLine: Record "Posted Whse. Receipt Line"; NewPurchaseLine: Record "Purchase Line"; var NewPostedWhseReceiptLine: Record "Posted Whse. Receipt Line")
    var
        LineNo: Integer;
    begin
        NewPostedWhseReceiptLine.Reset();
        NewPostedWhseReceiptLine.SetRange("No.", SourcePostedWhseReceiptLine."No.");
        if NewPostedWhseReceiptLine.FindLast() then
            LineNo := NewPostedWhseReceiptLine."Line No.";

        NewPostedWhseReceiptLine.Init();
        NewPostedWhseReceiptLine.TransferFields(SourcePostedWhseReceiptLine);
        NewPostedWhseReceiptLine."Line No." := LineNo + 10000;
        NewPostedWhseReceiptLine."Item No." := NewPurchaseLine."No.";
        NewPostedWhseReceiptLine."Variant Code" := NewPurchaseLine."Variant Code";
        NewPostedWhseReceiptLine."BET FN Size Run" := NewPurchaseLine."BET FN Size Run";
        NewPostedWhseReceiptLine."BET FN Size" := NewPurchaseLine."BET FN Size";
        NewPostedWhseReceiptLine."BET FN Colour" := NewPurchaseLine."BET FN Colour";
        NewPostedWhseReceiptLine."BET FN Statistic Colour Code" := NewPurchaseLine."BET FN Statistic Colour Code";
        NewPostedWhseReceiptLine."BET FN GTIN Code" := NewPurchaseLine."BET FN GTIN Code";
        NewPostedWhseReceiptLine.Quantity := 0;
        NewPostedWhseReceiptLine."Qty. (Base)" := 0;
        NewPostedWhseReceiptLine."BET FN Amount" := 0;
        NewPostedWhseReceiptLine."BET FN Amount LCY" := 0;
        NewPostedWhseReceiptLine."BET FN Quantity To Rc Part QM" := 0;
        NewPostedWhseReceiptLine."BET FN Quantity To Rcd Part QM" := 0;
        NewPostedWhseReceiptLine."BET FN Quantity To Rc Part QM" := 0;
        NewPostedWhseReceiptLine."BET FN Quantity To Rcd Part QM" := 0;
        NewPostedWhseReceiptLine."BET FN Quality Check Doc Crtd" := false;
        NewPostedWhseReceiptLine."BET FN Quality Check Doc No" := '';
        NewPostedWhseReceiptLine.Insert();
    end;
}

