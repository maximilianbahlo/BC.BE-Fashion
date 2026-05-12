/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079393 "BET FN Substitute Order Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Fashion Setup" = r,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Line" = rmi;

    procedure ProcessSubstituteOrder(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; HideDialog: Boolean; DeleteLinks: Boolean)
    begin
        if DeleteLinks then begin
            ClearSubstituteLinksForOrderSalesLine(SalesLine);
            ClearSubstituteLinksForReturnOrderSalesLine(SalesLine);
            exit;
        end;

        if SalesHeader."No." <> '' then begin
            CreateSubstituteOrderFromReturnOrder(SalesHeader, SalesLine, HideDialog);
            exit;
        end;

        CreateSubstituteOrderFromReturnLineSelection(SalesLine, HideDialog);
    end;

    local procedure CreateSubstituteOrderFromReturnLineSelection(var SalesLine: Record "Sales Line"; HideDialog: Boolean)
    var
        SalesHeader: Record "Sales Header";
    begin
        if not SalesLine.FindFirst() then
            exit;

        SalesHeader.Get(SalesLine."Document Type", SalesLine."Document No.");
        CreateSubstituteOrderFromReturnOrder(SalesHeader, SalesLine, HideDialog);
    end;

    local procedure CreateSubstituteOrderFromReturnOrder(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; HideDialog_P: Boolean)
    var
        NewSalesHeader_LT: Record "Sales Header";
        TempSalesHeaderCreated_LTT: Record "Sales Header" temporary;
        NewSalesLine_LT: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        PageManagement: Codeunit "Page Management";
        ReleaseSalesDoc_LC: Codeunit "Release Sales Document";
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        CreateSubstituteOrdersLbl: Label 'Create Substitute Orders @1@@@@@@@@@@@@@@@';
        CreateSubstituteOrdersQst: Label 'Would you like to create for the selected lines (no of lines: %1) substitute orders?', Comment = '%1';
    begin
        SalesLine_PT.SetFilter("BET FN Substitute Order No", '=%1', '');
        SalesLine_PT.SetFilter("BET FN Substitute Order Ln No", '=%1', 0);
        Count_L := SalesLine_PT.Count();
        if SalesLine_PT.FindSet(true) then begin

            if not HideDialog_P then
                if not ConfirmManagement.GetResponse(StrSubstNo(CreateSubstituteOrdersQst, Count_L), false) then
                    exit;

            CreateSubstituteSalesOrderHeader(SalesHeader_PT, NewSalesHeader_LT);
            TempSalesHeaderCreated_LTT.Init();
            TempSalesHeaderCreated_LTT."Document Type" := NewSalesHeader_LT."Document Type";
            TempSalesHeaderCreated_LTT."No." := NewSalesHeader_LT."No.";
            TempSalesHeaderCreated_LTT.Insert();

            Window_L.Open(CreateSubstituteOrdersLbl);
            repeat
                Index_L := Index_L + 1;
                Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                NewSalesLine_LT.Reset();
                Clear(NewSalesLine_LT);
                CreateSubstituteSalesOrderLine(NewSalesHeader_LT, NewSalesLine_LT, SalesLine_PT);

                SalesLine_PT."BET FN Substitute Order No" := NewSalesLine_LT."Document No.";
                SalesLine_PT."BET FN Substitute Order Ln No" := NewSalesLine_LT."Line No.";
                SalesLine_PT.Modify();
            until SalesLine_PT.Next() = 0;
            Window_L.Close();

            TempSalesHeaderCreated_LTT.Reset();
            if TempSalesHeaderCreated_LTT.FindSet() then
                repeat
                    NewSalesHeader_LT.Get(TempSalesHeaderCreated_LTT."Document Type", TempSalesHeaderCreated_LTT."No.");
                    ReleaseSalesDoc_LC.PerformManualRelease(NewSalesHeader_LT);
                until TempSalesHeaderCreated_LTT.Next() = 0;

            if not HideDialog_P then begin
                NewSalesHeader_LT.Get(NewSalesHeader_LT."Document Type", NewSalesHeader_LT."No.");
                PageManagement.PageRun(NewSalesHeader_LT);
            end;
        end;
    end;

    local procedure CreateSubstituteSalesOrderHeader(SalesHeader_PT: Record "Sales Header"; var NewSalesHeader_PT: Record "Sales Header")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        NewSalesHeader_PT.Reset();
        NewSalesHeader_PT.SetRange("Document Type", NewSalesHeader_PT."Document Type"::Order);
        NewSalesHeader_PT.SetRange("BET FN Substitute Order", true);
        NewSalesHeader_PT.SetRange("BET FN From Return Order No", SalesHeader_PT."No.");

        OnBeforeNewSalesHeaderFindFirst(NewSalesHeader_PT, SalesHeader_PT);

        if NewSalesHeader_PT.FindFirst() then
            exit;

        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Reorder Order Type" = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Sales Reorder Order Type"));

        NewSalesHeader_PT.Init();
        NewSalesHeader_PT."Document Type" := NewSalesHeader_PT."Document Type"::Order;
        NewSalesHeader_PT."No." := '';
        NewSalesHeader_PT.Insert(true);

        NewSalesHeader_PT.Validate("Sell-to Customer No.", SalesHeader_PT."Sell-to Customer No.");
        NewSalesHeader_PT.Validate("Ship-to Code", SalesHeader_PT."Ship-to Code");
        NewSalesHeader_PT.Validate("Currency Code", SalesHeader_PT."Currency Code");

        NewSalesHeader_PT."BET FN Order Type Variable" := FashionSetup_LT."Sales Reorder Order Type";

        if FashionSetup_LT."Central Warehouse Whole Sale" <> '' then
            NewSalesHeader_PT.Validate("Location Code", FashionSetup_LT."Central Warehouse Whole Sale");

        NewSalesHeader_PT."BET FN Substitute Order" := true;
        NewSalesHeader_PT."BET FN From Return Order No" := SalesHeader_PT."No.";

        OnBeforeNewSalesHeaderModify(NewSalesHeader_PT, SalesHeader_PT);

        NewSalesHeader_PT.Modify();
    end;

    local procedure CreateSubstituteSalesOrderLine(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; SourceSalesLine_PT: Record "Sales Line")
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

        SalesLine_PT."BET FN From Return Order No" := SourceSalesLine_PT."Document No.";
        SalesLine_PT."BET FN From Return Order Ln No" := SourceSalesLine_PT."Line No.";

        OnBeforeSalesLineModify(SalesLine_PT, SalesHeader_PT, SourceSalesLine_PT);

        SalesLine_PT.Modify();
    end;

    local procedure ClearSubstituteLinksForOrderSalesLine(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeDeleteLinksForOrderSalesLines(SalesLine_PT, IsHandled);
        if IsHandled then
            exit;
        // clear links on linked sales line
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Order) and (SalesLine_PT."BET FN From Return Order No" <> '') then begin
            SalesLine_LT.Get(SalesLine_LT."Document Type"::"Return Order", SalesLine_PT."BET FN From Return Order No", SalesLine_PT."BET FN From Return Order Ln No");
            SalesLine_LT."BET FN Substitute Order No" := '';
            SalesLine_LT."BET FN Substitute Order Ln No" := 0;
            SalesLine_LT.Modify();
        end;
    end;

    local procedure ClearSubstituteLinksForReturnOrderSalesLine(var SalesLine_PT: Record "Sales Line")
    var
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeDeleteLinksForReturnOrderSalesLines(SalesLine_PT, IsHandled);
        if IsHandled then
            exit;
        // clear links on linked sales line
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::"Return Order") and (SalesLine_PT."BET FN Substitute Order No" <> '') then begin
            SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, SalesLine_PT."BET FN Substitute Order No", SalesLine_PT."BET FN Substitute Order Ln No");
            SalesLine_LT."BET FN From Return Order No" := '';
            SalesLine_LT."BET FN From Return Order Ln No" := 0;
            SalesLine_LT.Modify();
        end;
    end;

    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure CreateSubstOrderFromReturnOrdFromLine(var SalesLine: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
    begin
        ProcessSubstituteOrder(SalesLine, SalesHeader, false, false);
    end;

    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure CreateSubstOrderFromReturnOrd(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; HideDialog_P: Boolean)
    begin
        ProcessSubstituteOrder(SalesLine_PT, SalesHeader_PT, HideDialog_P, false);
    end;


    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure CreateSalesOrderHeader(SalesHeader_PT: Record "Sales Header"; var NewSalesHeader_PT: Record "Sales Header")
    begin
        CreateSubstituteSalesOrderHeader(SalesHeader_PT, NewSalesHeader_PT);
    end;


    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure CreateSalesOrderLine(SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; SourceSalesLine_PT: Record "Sales Line")
    begin
        CreateSubstituteSalesOrderLine(SalesHeader_PT, SalesLine_PT, SourceSalesLine_PT);
    end;


    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure DeleteLinksForOrderSalesLines(var SalesLine_PT: Record "Sales Line")
    begin
        ClearSubstituteLinksForOrderSalesLine(SalesLine_PT);
    end;


    [Obsolete('#48830 Pending removal - Procedure is no longer part of the public API (30.0)', '28.0')]
    procedure DeleteLinksForReturnOrderSalesLines(var SalesLine_PT: Record "Sales Line")
    begin
        ClearSubstituteLinksForReturnOrderSalesLine(SalesLine_PT);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeleteLinksForOrderSalesLines(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeDeleteLinksForReturnOrderSalesLines(var SalesLine_PT: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNewSalesHeaderFindFirst(var NewSalesHeader: Record "Sales Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNewSalesHeaderModify(var NewSalesHeader: Record "Sales Header"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSalesLineModify(var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header"; SourceSalesLine: Record "Sales Line")
    begin
    end;
}

