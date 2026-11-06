namespace BeTerna.Fashion.Demo.Planning;

using Microsoft.Inventory.Ledger;
using Microsoft.Sales.Document;

codeunit 5399150 "Create NOS Dispo Data"
{
    Access = Internal;
    Permissions =
        tabledata "BET FN Fashion Setup" = r,
        tabledata "BET FN Planning Setup" = r,
        tabledata "Sales Header" = rim,
        tabledata "Sales Line" = i;

    var
        MissingSetupErr: Label 'The %1 required for NOS demo data is missing.', Comment = '%1 = setup table caption';

    trigger OnRun()
    var
        Scenario: Codeunit "NOS Planning Scenario";
        ArticleIndex: Integer;
    begin
        for ArticleIndex := 1 to Scenario.GetArticleCount() do begin
            Scenario.InitializeArticleScenario(ArticleIndex);
            CreateOpeningInventory(Scenario);
            CreateCurrentSales(Scenario);
            CreateSalesOrders(Scenario);
        end;
    end;

    procedure CreateOpeningInventory(Scenario: Codeunit "NOS Planning Scenario")
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        VariantIndex: Integer;
        LocationIndex: Integer;
        LocationCode: Code[10];
        OpeningDocumentNo: Code[20];
        OpeningDocumentTok: Label '%1-OPENING', Locked = true;
        LocationOpeningDocumentTok: Label '%1-OPENING-%2', Locked = true;
    begin
        Scenario.CheckConfiguration();
        OpeningDocumentNo := CopyStr(StrSubstNo(OpeningDocumentTok, Scenario.GetReferenceCode()), 1, MaxStrLen(OpeningDocumentNo));
        for VariantIndex := 1 to Scenario.GetVariantCount() do
            NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Purchase, Scenario.GetVendorNo(), Scenario.GetVariantCode(VariantIndex), Scenario.GetOpeningLocationCode(), Scenario.GetPeriodDate(1) - 3, OpeningDocumentNo, Scenario.GetVariantQuantity(VariantIndex, 1, 300));

        for LocationIndex := 1 to Scenario.GetLocationCount() do begin
            LocationCode := Scenario.GetLocationCode(LocationIndex);
            if LocationCode <> Scenario.GetOpeningLocationCode() then begin
                OpeningDocumentNo := CopyStr(StrSubstNo(LocationOpeningDocumentTok, Scenario.GetReferenceCode(), LocationCode), 1, MaxStrLen(OpeningDocumentNo));
                for VariantIndex := 1 to Scenario.GetVariantCount() do
                    NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Purchase, Scenario.GetVendorNo(), Scenario.GetVariantCode(VariantIndex), LocationCode, Scenario.GetPeriodDate(1) - 3, OpeningDocumentNo, Scenario.GetVariantQuantity(VariantIndex, 1, 300));
            end;
        end;
    end;

    local procedure CreateCurrentSales(Scenario: Codeunit "NOS Planning Scenario")
    var
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        CustomerNo: Code[20];
        PeriodIndex: Integer;
        LocationIndex: Integer;
    begin
        Scenario.CheckConfiguration();
        CustomerNo := NOSPlanningMovement.GetCustomerNo();
        for PeriodIndex := 1 to 7 do
            for LocationIndex := 1 to Scenario.GetLocationCount() do
                CreateCurrentLocationSales(Scenario, CustomerNo, PeriodIndex, LocationIndex);
    end;

    local procedure CreateCurrentLocationSales(Scenario: Codeunit "NOS Planning Scenario"; CustomerNo: Code[20]; PeriodIndex: Integer; LocationIndex: Integer)
    var
        ItemLedgerEntry: Record "Item Ledger Entry";
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        LocationCode: Code[10];
        SalesDocumentNo: Code[20];
        ReturnDocumentNo: Code[20];
        PostingDate: Date;
        ReturnDate: Date;
        VariantIndex: Integer;
        Quantity: Decimal;
        ReturnQuantity: Decimal;
        SalesDocumentTok: Label '%1-ACT-%2-%3', Locked = true;
        ReturnDocumentTok: Label '%1-RET-%2-%3', Locked = true;
    begin
        PostingDate := Scenario.GetPeriodDate(PeriodIndex);
        if PostingDate > WorkDate() then
            PostingDate := WorkDate();
        ReturnDate := PostingDate + 1;
        if ReturnDate > WorkDate() then
            ReturnDate := WorkDate();
        LocationCode := Scenario.GetLocationCode(LocationIndex);
        SalesDocumentNo := CopyStr(StrSubstNo(SalesDocumentTok, Scenario.GetReferenceCode(), PeriodIndex, LocationCode), 1, MaxStrLen(SalesDocumentNo));
        ReturnDocumentNo := CopyStr(StrSubstNo(ReturnDocumentTok, Scenario.GetReferenceCode(), PeriodIndex, LocationCode), 1, MaxStrLen(ReturnDocumentNo));
        for VariantIndex := 1 to Scenario.GetVariantCount() do begin
            Quantity := Scenario.GetLocationQuantity(VariantIndex, LocationIndex, PeriodIndex, 80);
            if Quantity > 0 then begin
                NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Sale, CustomerNo, Scenario.GetVariantCode(VariantIndex), LocationCode, PostingDate, SalesDocumentNo, Quantity);
                if PeriodIndex in [2, 5, 7] then begin
                    ReturnQuantity := Round(Quantity / 4, 1);
                    if ReturnQuantity > 0 then
                        NOSPlanningMovement.PostItemMovement(Scenario.GetItemNo(), Scenario.GetVariantColour(VariantIndex), ItemLedgerEntry."Entry Type"::Sale, CustomerNo, Scenario.GetVariantCode(VariantIndex), LocationCode, ReturnDate, ReturnDocumentNo, -ReturnQuantity);
                end;
            end;
        end;
    end;

    procedure CreateSalesOrders(Scenario: Codeunit "NOS Planning Scenario")
    var
        FashionSetup: Record "BET FN Fashion Setup";
        PlanningSetup: Record "BET FN Planning Setup";
        NOSPlanningMovement: Codeunit "NOS Planning Movement";
        CustomerNo: Code[20];
        PeriodIndex: Integer;
        LocationIndex: Integer;
    begin
        Scenario.CheckConfiguration();
        FashionSetup.SetLoadFields("Sales Preorder Order Type");
        if not FashionSetup.Get() then
            Error(MissingSetupErr, FashionSetup.TableCaption());
        FashionSetup.TestField("Sales Preorder Order Type");
        PlanningSetup.SetLoadFields("Order Season NOS");
        if not PlanningSetup.Get(0) then
            Error(MissingSetupErr, PlanningSetup.TableCaption());
        CustomerNo := NOSPlanningMovement.GetCustomerNo();
        for PeriodIndex := 1 to 13 do
            for LocationIndex := 1 to Scenario.GetLocationCount() do
                CreateSalesOrder(Scenario, CustomerNo, FashionSetup."Sales Preorder Order Type", PlanningSetup."Order Season NOS", PeriodIndex, LocationIndex);
    end;

    local procedure CreateSalesOrder(Scenario: Codeunit "NOS Planning Scenario"; CustomerNo: Code[20]; OrderTypeCode: Code[10]; SeasonCode: Code[10]; PeriodIndex: Integer; LocationIndex: Integer)
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
        LocationCode: Code[10];
        ScenarioReference: Text[35];
        PeriodDate: Date;
        VariantIndex: Integer;
    begin
        LocationCode := Scenario.GetLocationCode(LocationIndex);
        ScenarioReference := GetScenarioReference(Scenario, PeriodIndex, LocationCode);
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("Your Reference", ScenarioReference);
        if not SalesHeader.IsEmpty() then
            exit;

        SalesHeader.Reset();
        PeriodDate := Scenario.GetPeriodDate(PeriodIndex);
        SalesHeader.Init();
        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);
        SalesHeader.Validate("BET FN Order Type Variable", OrderTypeCode);
        SalesHeader.Validate("BET FN Order Season", SeasonCode);
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Validate("Your Reference", ScenarioReference);
        SalesHeader.Validate("Shipment Date", PeriodDate);
        SalesHeader.Modify(true);

        for VariantIndex := 1 to Scenario.GetVariantCount() do begin
            SalesLine.Init();
            SalesLine.SetHideValidationDialog(true);
            SalesLine."Document Type" := SalesHeader."Document Type";
            SalesLine."Document No." := SalesHeader."No.";
            SalesLine."Line No." := VariantIndex * 10000;
            SalesLine.Validate(Type, SalesLine.Type::Item);
            SalesLine.Validate("No.", Scenario.GetItemNo());
            SalesLine.Validate("Variant Code", Scenario.GetVariantCode(VariantIndex));
            SalesLine.Validate("Location Code", LocationCode);
            SalesLine.Validate(Quantity, Scenario.GetLocationQuantity(VariantIndex, LocationIndex, PeriodIndex, 100));
            SalesLine.Validate("Shipment Date", PeriodDate);
            SalesLine.Insert(true);
            SalesLine.TestField("Outstanding Quantity", Scenario.GetLocationQuantity(VariantIndex, LocationIndex, PeriodIndex, 100));
            SalesLine.TestField("Shipment Date", PeriodDate);
        end;
    end;

    local procedure GetScenarioReference(Scenario: Codeunit "NOS Planning Scenario"; PeriodIndex: Integer; LocationCode: Code[10]): Text[35]
    var
        ReferenceTok: Label '%1-DEMO-%2-%3', Locked = true;
    begin
        exit(CopyStr(StrSubstNo(ReferenceTok, Scenario.GetReferenceCode(), PeriodIndex, LocationCode), 1, 35));
    end;
}