/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079393 "Substitute Order Mgt."
{
    //  BEDAV LT 23.06.16 Fashion Sales Order statt Sales Order aufrufen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure CreateSubstOrderFromReturnOrd(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; HideDialog_P: Boolean)
    var
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        NewSalesHeader_LT: Record "Sales Header";
        NewSalesLine_LT: Record "Sales Line";
        ReleaseSalesDoc_LC: Codeunit "Release Sales Document";
        Window_L: Dialog;
        Index_L: Integer;
        Count_L: Integer;
        NoOfSalesOrderCreated_L: Integer;
        CreateSubstituteOrdersLbl: Label 'Create Substitute Orders @1@@@@@@@@@@@@@@@';
        CreateSubstituteOrdersQst: Label 'Would you like to create for the selected lines (no of lines: %1) substitute orders?', Comment = '%1';
    begin
        SalesLine_PT.SetFilter("Substitute Order No.", '=%1', '');
        SalesLine_PT.SetFilter("Substitute Order Line No.", '=%1', 0);
        if SalesLine_PT.FindSet(true, false) then begin
            Count_L := SalesLine_PT.Count();

            if not HideDialog_P then
                if not Confirm(StrSubstNo(CreateSubstituteOrdersQst, Count_L)) then
                    exit;

            Window_L.Open(CreateSubstituteOrdersLbl);
            repeat
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
                CreateSalesOrderHeader(SalesHeader_PT, NewSalesHeader_LT);

                if not TempSalesHeaderCreated_LTT.Get(NewSalesHeader_LT."Document Type", NewSalesHeader_LT."No.") then begin
                    TempSalesHeaderCreated_LTT.Init();
                    TempSalesHeaderCreated_LTT."Document Type" := NewSalesHeader_LT."Document Type";
                    TempSalesHeaderCreated_LTT."No." := NewSalesHeader_LT."No.";
                    TempSalesHeaderCreated_LTT.Insert();
                    NoOfSalesOrderCreated_L := NoOfSalesOrderCreated_L + 1;
                end;

                NewSalesLine_LT.Reset();
                Clear(NewSalesLine_LT);
                CreateSalesOrderLine(NewSalesHeader_LT, NewSalesLine_LT, SalesLine_PT);

                SalesLine_PT."Substitute Order No." := NewSalesLine_LT."Document No.";
                SalesLine_PT."Substitute Order Line No." := NewSalesLine_LT."Line No.";
                SalesLine_PT.Modify();
            until SalesLine_PT.Next() = 0;
            Window_L.Close();

            TempSalesHeaderCreated_LTT.Reset();
            if TempSalesHeaderCreated_LTT.Find('-') then begin
                repeat
                    NewSalesHeader_LT.Reset();
                    NewSalesHeader_LT.Get(TempSalesHeaderCreated_LTT."Document Type", TempSalesHeaderCreated_LTT."No.");
                    Clear(ReleaseSalesDoc_LC);
                    ReleaseSalesDoc_LC.PerformManualRelease(NewSalesHeader_LT);
                until TempSalesHeaderCreated_LTT.Next() = 0;

                if not HideDialog_P then begin
                    NewSalesHeader_LT.Get(NewSalesHeader_LT."Document Type", NewSalesHeader_LT."No.");
                    Page.Run(Page::"Sales Order", NewSalesHeader_LT);
                end;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateSalesOrderHeader(SalesHeader_PT: Record "Sales Header"; var NewSalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "Fashion Setup";
    begin
        NewSalesHeader_PT.Reset();
        NewSalesHeader_PT.SetRange("Document Type", NewSalesHeader_PT."Document Type"::Order);
        NewSalesHeader_PT.SetRange("Substitute Order", true);
        NewSalesHeader_PT.SetRange("From Return Order No.", SalesHeader_PT."No.");
        if NewSalesHeader_PT.FindFirst() then
            exit;

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Sales Reorder Order Type");

        NewSalesHeader_PT.Init();
        NewSalesHeader_PT."Document Type" := NewSalesHeader_PT."Document Type"::Order;
        NewSalesHeader_PT."No." := '';
        NewSalesHeader_PT.Insert(true);

        NewSalesHeader_PT.Validate("Sell-to Customer No.", SalesHeader_PT."Sell-to Customer No.");
        NewSalesHeader_PT.Validate("Ship-to Code", SalesHeader_PT."Ship-to Code");
        NewSalesHeader_PT.Validate("Currency Code", SalesHeader_PT."Currency Code");

        NewSalesHeader_PT."Order Type (variable)" := FashionSetup_LT."Sales Reorder Order Type";

        if FashionSetup_LT."Central Warehouse Whole Sale" <> '' then
            NewSalesHeader_PT.validate("Location Code", FashionSetup_LT."Central Warehouse Whole Sale");

        NewSalesHeader_PT."Substitute Order" := true;
        NewSalesHeader_PT."From Return Order No." := SalesHeader_PT."No.";
        NewSalesHeader_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateSalesOrderLine(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; SourceSalesLine_PT: Record "Sales Line")
    var
        NextLineNo_L: Integer;
    begin
        SalesLine_PT.Reset();
        SalesLine_PT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_PT.SetRange("Document No.", SalesHeader_PT."No.");
        if SalesLine_PT.FindLast() then
            NextLineNo_L := SalesLine_PT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        SalesLine_PT.Init();
        SalesLine_PT."Document Type" := SalesHeader_PT."Document Type";
        SalesLine_PT."Document No." := SalesHeader_PT."No.";
        SalesLine_PT."Line No." := NextLineNo_L;
        SalesLine_PT.Insert(true);

        SalesLine_PT.Validate(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.Validate("No.", SourceSalesLine_PT."No.");

        SalesLine_PT.Validate("Variant Code", SourceSalesLine_PT."Variant Code");
        SalesLine_PT.Validate(Quantity, SourceSalesLine_PT.Quantity);
        SalesLine_PT.Validate("Unit Price", SourceSalesLine_PT."Unit Price");
        SalesLine_PT.Validate("Line Discount %", SourceSalesLine_PT."Line Discount %");

        SalesLine_PT."From Return Order No." := SourceSalesLine_PT."Document No.";
        SalesLine_PT."From Return Order Line No." := SourceSalesLine_PT."Line No.";

        SalesLine_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure DeleteLinksForOrderSalesLines(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 09.09.2019
        // clear links on linked sales line
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Order) and (SalesLine_PT."From Return Order No." <> '') then begin
            SalesLine_LT.Get(SalesLine_LT."Document Type"::"Return Order", SalesLine_PT."From Return Order No.", SalesLine_PT."From Return Order Line No.");
            SalesLine_LT."Substitute Order No." := '';
            SalesLine_LT."Substitute Order Line No." := 0;
            SalesLine_LT.Modify();
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteLinksForReturnOrderSalesLines(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // beterna SKe 09.09.2019
        // clear links on linked sales line
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Return Order") and (SalesLine_PT."Substitute Order No." <> '') then begin
            SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, SalesLine_PT."Substitute Order No.", SalesLine_PT."Substitute Order Line No.");
            SalesLine_LT."From Return Order No." := '';
            SalesLine_LT."From Return Order Line No." := 0;
            SalesLine_LT.Modify();
        end;
    end;
}

