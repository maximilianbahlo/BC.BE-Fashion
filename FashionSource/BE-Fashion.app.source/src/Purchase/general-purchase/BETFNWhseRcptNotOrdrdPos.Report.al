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
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Purchase Header" = r,
                      tabledata "Purchase Line" = rmi,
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
                        Caption = 'Purchase Order No.';
                        ToolTip = 'Specifies the Purchase Order No.';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            PurchHeader_LT: Record "Purchase Header";
                        begin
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

    procedure GetWhsReceiptLine(WhsRecLine_PT: Record "Warehouse Receipt Line")
    var
        PurchHeader_LT: Record "Purchase Header";
    begin
        Clear(WhsRecLine_GT);
        WhsRecLine_GT := WhsRecLine_PT;
        ItemNo_G := WhsRecLine_GT."Item No.";
        VendorItemNo_G := WhsRecLine_GT."BET FN Vendor No";
        ItemDescription_G := CopyStr(WhsRecLine_GT.Description, 1, 100);
        OrderNo_G := WhsRecLine_GT."Source No.";
        SizeRun_G := WhsRecLine_GT."BET FN Size Run";
        Colour_G := WhsRecLine_GT."BET FN Colour";

        PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, WhsRecLine_PT."Source No.");
        Vendor_G := PurchHeader_LT."Buy-from Vendor No.";
    end;

    procedure InsertNewOrderLine()
    var
        ColoursAss_LT: Record "BET FN Colours Assigned";
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        WhsRecHeader_LT: Record "Warehouse Receipt Header";
        WhsRecLine_LT: Record "Warehouse Receipt Line";
        PurchasesWarehouseMgt: Codeunit "Purchases Warehouse Mgt.";
        ReleasePurchDoc_LC: Codeunit "Release Purchase Document";
        DocIsToRelease_L: Boolean;
        Window_L: Dialog;
        LineNo_L: Integer;
        DeclareOrderNoSizeRunErr: Label 'You have to declare Order No., Size Run, Size, Colour, Quantity, Unit Cost and Sales Price.';
        InsertNewLineLbl: Label 'Insert new Line.';
    begin
        if (SizeRun_G = '') or
           (Size_G = '') or
           (Colour_G = '') or
           (Quantity_G = 0) or
           (PurchPrice_G = 0) or
           (GrossSalesPrice_G = 0) or
           (OrderNo_G = '')
        then
            Error(DeclareOrderNoSizeRunErr);

        WhsRecHeader_LT.Reset();
        WhsRecHeader_LT.Get(WhsRecLine_GT."No.");
        WhsRecHeader_LT.TestField("Location Code");

        Window_L.Open(InsertNewLineLbl);

        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange("Document No.", OrderNo_G);
        PurchLine_LT.FindLast();
        LineNo_L := PurchLine_LT."Line No." + 10000;

        DocIsToRelease_L := false;
        PurchHeader_LT.Reset();
        PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, OrderNo_G);
        if PurchHeader_LT.Status = PurchHeader_LT.Status::Released then begin
            DocIsToRelease_L := true;
            ReleasePurchDoc_LC.Reopen(PurchHeader_LT);
        end;


        PurchLine_LT.Init();
        PurchLine_LT."Document Type" := PurchHeader_LT."Document Type";
        PurchLine_LT."Document No." := PurchHeader_LT."No.";
        PurchLine_LT."Line No." := LineNo_L;
        PurchLine_LT.Insert(true);

        PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.Validate("No.", ItemNo_G);
        PurchLine_LT.Validate("Location Code", WhsRecHeader_LT."Location Code");
        PurchLine_LT."BET FN Size Run" := SizeRun_G;
        PurchLine_LT."BET FN Size" := Size_G;
        PurchLine_LT.Validate("BET FN Colour", Colour_G);

        ColoursAss_LT.Reset();
        ColoursAss_LT.Get(ItemNo_G, Colour_G);

        PurchLine_LT.Validate("Direct Unit Cost", PurchPrice_G);
        PurchLine_LT.Validate("BET FN Gross Sales Price LCY", GrossSalesPrice_G);
        PurchLine_LT.Modify();

        if DocIsToRelease_L then
            ReleasePurchDoc_LC.Run(PurchHeader_LT);

        // Insert line in Warehouse Receipt
        PurchasesWarehouseMgt.PurchLine2ReceiptLine(WhsRecHeader_LT, PurchLine_LT);

        WhsRecLine_LT.Reset();
        WhsRecLine_LT.SetRange("No.", WhsRecLine_GT."No.");
        WhsRecLine_LT.FindLast();
        WhsRecHeader_LT."BET FN Allowance Overship" := true;
        WhsRecHeader_LT.Modify();
        WhsRecLine_LT.Validate("BET FN Colour");
        WhsRecLine_LT.Validate("Qty. to Receive", Quantity_G);
        WhsRecLine_LT.Modify();

        Window_L.Close();
    end;
}

