namespace BeTerna.Fashion.Demo.Sales;

using BeTerna.Fashion.Demo.Inventory;
using BeTerna.Fashion.Demo.Tool;
using Microsoft.Sales.Document;

codeunit 5399159 "Create Pick Prop Sales Orders"
{
    Access = Internal;
#pragma warning disable AC0032
    Permissions =
        tabledata "BET FN Order Type" = r,
        tabledata "Sales Header" = rim,
        tabledata "Sales Line" = ri;
#pragma warning restore AC0032

    var
        LibraryUtility: Codeunit "Library - Utility";
        CustomerModule: Codeunit "Create Fashion Customer";
        FashionItem: Codeunit "Create Fashion Item";
        VariantModule: Codeunit "Create Item Variant";
        LocationModule: Codeunit "Create Fashion Location";
        SeasonModule: Codeunit "Create Season";

    trigger OnRun()
    begin
        CreateOrder_PantsSlimRift_FashionExpress();
        CreateOrder_SkirtAlinaMirage_ActiveChic();
        CreateOrder_BlousePeruVerve_TrendyWays();
        CreateOrder_Jeggings_FashionExpress();
        CreateOrder_SkirtSapporoCrest_SportSphere();
        CreateOrder_TshirtShirtRift_ChicTrends();

        CreateOrder_MultiItem_ActiveChic();
        CreateOrder_LargeMultiItem_TrendyWays();
        CreateOrder_CupBraPetal_SportSphere();
        CreateOrder_LargeMultiItem_ChicTrends();
        CreateOrder_BodyZest_FashionExpress();

        CreateOrder_VestRadiant_FashionHub();
        CreateOrder_JacketNoir_UrbanLifestyle();
        CreateOrder_LargeMultiItem_FashionHub();
        CreateOrder_PantQuasar_UrbanLifestyle();
        CreateOrder_SkirtPeggNebula_FashionExpress();
    end;

    local procedure CreateOrder_PantsSlimRift_FashionExpress()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemPantsSlimRift();
        CustomerNo := CustomerModule.CreateCustomerFashionExpress();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+3D>', 15,
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant100().Code, 1, 10),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant101().Code, 1, 10),
            CopyStr(VariantModule.CreateItemPantsSlimRiftVariant102().Code, 1, 10));
    end;

    local procedure CreateOrder_SkirtAlinaMirage_ActiveChic()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemSkirtAlinaMirage();
        CustomerNo := CustomerModule.CreateCustomerActiveChicKG();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+5D>', 20,
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemSkirtAlinaMirageVariant10().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_BlousePeruVerve_TrendyWays()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemBlousePeruVerve();
        CustomerNo := CustomerModule.CreateCustomerTrendyWaysGmbH();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+4D>', 10,
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemBlousePeruVerveVariant2().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_Jeggings_FashionExpress()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemJeggingsSlimFitEnigma();
        CustomerNo := CustomerModule.CreateCustomerFashionExpress();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+7D>', 25,
            CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemJeggingsSlimFitEnigmaVariant10().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_SkirtSapporoCrest_SportSphere()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemSkirtSapporoCrest();
        CustomerNo := CustomerModule.CreateCustomerSportSphereGmbH();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+6D>', 12,
            CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant100().Code, 1, 10),
            CopyStr(VariantModule.CreateItemSkirtSapporoCrestVariant101().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_TshirtShirtRift_ChicTrends()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemTshirtShirtRift();
        CustomerNo := CustomerModule.CreateCustomerChicTrendsLtd();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+3D>', 30,
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemTshirtShirtRiftVariant2().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_VestRadiant_FashionHub()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemVestRadiant();
        CustomerNo := CustomerModule.CreateCustomerFashionHub();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+5D>', 18,
            CopyStr(VariantModule.CreateItemVestRadiantVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemVestRadiantVariant10().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_JacketNoir_UrbanLifestyle()
    var
        ItemNo: Code[20];
        CustomerNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemJacketNoir();
        CustomerNo := CustomerModule.CreateCustomerUrbanLifestyle();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+10D>', 8,
            CopyStr(VariantModule.CreateItemJacketNoirVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemJacketNoirVariant2().Code, 1, 10),
            '');
    end;

    local procedure CreateOrder_MultiItem_ActiveChic()
    var
        SalesHeader: Record "Sales Header";
        CustomerNo: Code[20];
        Item1: Code[20];
        Item2: Code[20];
    begin
        Item1 := FashionItem.CreateItemHikingBootCrimson();
        Item2 := FashionItem.CreateItemPantQuasar();
        CustomerNo := CustomerModule.CreateCustomerActiveChicKG();
        if ExistsSalesOrderForScenario(CustomerNo, Item1) then
            exit;

        SalesHeader := CreateSalesOrderHeader(CustomerNo, '<+4D>');
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant1().Code, 1, 10), 5);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant2().Code, 1, 10), 5);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant10().Code, 1, 10), 5);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPantQuasarVariant1().Code, 1, 10), 20);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPantQuasarVariant2().Code, 1, 10), 20);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPantQuasarVariant10().Code, 1, 10), 20);
        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateOrder_LargeMultiItem_TrendyWays()
    var
        SalesHeader: Record "Sales Header";
        CustomerNo: Code[20];
        Item1: Code[20];
        Item2: Code[20];
        Item3: Code[20];
    begin
        Item1 := FashionItem.CreateItemBodyZest();
        Item2 := FashionItem.CreateItemPumpsStellar();
        Item3 := FashionItem.CreateItemSkirtRhapsody();
        CustomerNo := CustomerModule.CreateCustomerTrendyWaysGmbH();
        if ExistsSalesOrderForScenario(CustomerNo, Item1) then
            exit;

        SalesHeader := CreateSalesOrderHeader(CustomerNo, '<+5D>');
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemBodyZestVariant1().Code, 1, 10), 8);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemBodyZestVariant2().Code, 1, 10), 8);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemBodyZestVariant10().Code, 1, 10), 8);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemBodyZestVariant11().Code, 1, 10), 8);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPumpsStellarVariant1().Code, 1, 10), 6);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPumpsStellarVariant10().Code, 1, 10), 6);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPumpsStellarVariant11().Code, 1, 10), 6);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemPumpsStellarVariant12().Code, 1, 10), 6);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemSkirtRhapsodyVariant10().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemSkirtRhapsodyVariant11().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemSkirtRhapsodyVariant12().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemSkirtRhapsodyVariant13().Code, 1, 10), 10);
        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateOrder_CupBraPetal_SportSphere()
    var
        CustomerNo: Code[20];
        ItemNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemCupBraPetal();
        CustomerNo := CustomerModule.CreateCustomerSportSphereGmbH();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+3D>', 14,
            CopyStr(VariantModule.CreateItemCupBraPetalVariant1().Code, 1, 10),
            CopyStr(VariantModule.CreateItemCupBraPetalVariant2().Code, 1, 10),
            CopyStr(VariantModule.CreateItemCupBraPetalVariant10().Code, 1, 10));
    end;

    local procedure CreateOrder_LargeMultiItem_ChicTrends()
    var
        SalesHeader: Record "Sales Header";
        CustomerNo: Code[20];
        Item1: Code[20];
        Item2: Code[20];
        Item3: Code[20];
    begin
        Item1 := FashionItem.CreateItemSatinLook20Vervo();
        Item2 := FashionItem.CreateItemSkirtPeggNebula();
        Item3 := FashionItem.CreateItemCupBraPetal();
        CustomerNo := CustomerModule.CreateCustomerChicTrendsLtd();
        if ExistsSalesOrderForScenario(CustomerNo, Item1) then
            exit;

        SalesHeader := CreateSalesOrderHeader(CustomerNo, '<+6D>');
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant1().Code, 1, 10), 12);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant10().Code, 1, 10), 12);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant11().Code, 1, 10), 12);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant12().Code, 1, 10), 12);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant1().Code, 1, 10), 18);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant10().Code, 1, 10), 18);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant11().Code, 1, 10), 18);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemCupBraPetalVariant100().Code, 1, 10), 9);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemCupBraPetalVariant101().Code, 1, 10), 9);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemCupBraPetalVariant102().Code, 1, 10), 9);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemCupBraPetalVariant103().Code, 1, 10), 9);
        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateOrder_BodyZest_FashionExpress()
    var
        CustomerNo: Code[20];
        ItemNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemBodyZest();
        CustomerNo := CustomerModule.CreateCustomerFashionExpress();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+5D>', 16,
            CopyStr(VariantModule.CreateItemBodyZestVariant12().Code, 1, 10),
            CopyStr(VariantModule.CreateItemBodyZestVariant13().Code, 1, 10),
            CopyStr(VariantModule.CreateItemBodyZestVariant14().Code, 1, 10));
    end;

    local procedure CreateOrder_LargeMultiItem_FashionHub()
    var
        SalesHeader: Record "Sales Header";
        CustomerNo: Code[20];
        Item1: Code[20];
        Item2: Code[20];
        Item3: Code[20];
    begin
        Item1 := FashionItem.CreateItemCupBraPetal();
        Item2 := FashionItem.CreateItemHikingBootCrimson();
        Item3 := FashionItem.CreateItemPumpsStellar();
        CustomerNo := CustomerModule.CreateCustomerFashionHub();
        if ExistsSalesOrderForScenario(CustomerNo, Item1) then
            exit;

        SalesHeader := CreateSalesOrderHeader(CustomerNo, '<+8D>');
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemCupBraPetalVariant104().Code, 1, 10), 7);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemCupBraPetalVariant105().Code, 1, 10), 7);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemCupBraPetalVariant106().Code, 1, 10), 7);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemCupBraPetalVariant107().Code, 1, 10), 7);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant11().Code, 1, 10), 4);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant12().Code, 1, 10), 4);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemHikingBootCrimsonVariant13().Code, 1, 10), 4);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemPumpsStellarVariant13().Code, 1, 10), 11);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemPumpsStellarVariant14().Code, 1, 10), 11);
        CreateSalesLine(SalesHeader, Item3, CopyStr(VariantModule.CreateItemPumpsStellarVariant15().Code, 1, 10), 11);
        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateOrder_PantQuasar_UrbanLifestyle()
    var
        CustomerNo: Code[20];
        ItemNo: Code[20];
    begin
        ItemNo := FashionItem.CreateItemPantQuasar();
        CustomerNo := CustomerModule.CreateCustomerUrbanLifestyle();
        if ExistsSalesOrderForScenario(CustomerNo, ItemNo) then
            exit;

        CreateReleasedSalesOrder(CustomerNo, ItemNo, '<+6D>', 22,
            CopyStr(VariantModule.CreateItemPantQuasarVariant11().Code, 1, 10),
            CopyStr(VariantModule.CreateItemPantQuasarVariant12().Code, 1, 10),
            CopyStr(VariantModule.CreateItemPantQuasarVariant13().Code, 1, 10));
    end;

    local procedure CreateOrder_SkirtPeggNebula_FashionExpress()
    var
        SalesHeader: Record "Sales Header";
        CustomerNo: Code[20];
        Item1: Code[20];
        Item2: Code[20];
    begin
        Item1 := FashionItem.CreateItemSkirtPeggNebula();
        Item2 := FashionItem.CreateItemSatinLook20Vervo();
        CustomerNo := CustomerModule.CreateCustomerFashionExpress();
        if ExistsSalesOrderForScenario(CustomerNo, Item1) then
            exit;

        SalesHeader := CreateSalesOrderHeader(CustomerNo, '<+4D>');
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant100().Code, 1, 10), 15);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant101().Code, 1, 10), 15);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant102().Code, 1, 10), 15);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant103().Code, 1, 10), 15);
        CreateSalesLine(SalesHeader, Item1, CopyStr(VariantModule.CreateItemSkirtPeggNebulaVariant104().Code, 1, 10), 15);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant13().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant14().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant15().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant16().Code, 1, 10), 10);
        CreateSalesLine(SalesHeader, Item2, CopyStr(VariantModule.CreateItemSatinLook20VervoVariant17().Code, 1, 10), 10);
        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateReleasedSalesOrder(CustomerNo: Code[20]; ItemNo: Code[20]; ShipmentDateFormula: Text; Qty: Decimal; Variant1: Code[10]; Variant2: Code[10]; Variant3: Code[10])
    var
        SalesHeader: Record "Sales Header";
    begin
        SalesHeader := CreateSalesOrderHeader(CustomerNo, ShipmentDateFormula);

        CreateSalesLine(SalesHeader, ItemNo, Variant1, Qty);
        if Variant2 <> '' then
            CreateSalesLine(SalesHeader, ItemNo, Variant2, Qty);
        if Variant3 <> '' then
            CreateSalesLine(SalesHeader, ItemNo, Variant3, Qty);

        ReleaseSalesOrder(SalesHeader);
    end;

    local procedure CreateSalesOrderHeader(CustomerNo: Code[20]; ShipmentDateFormula: Text) SalesHeader: Record "Sales Header"
    var
        BETFNOrderType: Record "BET FN Order Type";
        ShipDateFormula: DateFormula;
        LocationCode: Code[10];
    begin
        LocationCode := LocationModule.CreateLocationCentralWarehouseWholesale();
        Evaluate(ShipDateFormula, ShipmentDateFormula);

        SalesHeader.SetHideValidationDialog(true);
        SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
        SalesHeader.Insert(true);
        SalesHeader.Validate("Sell-to Customer No.", CustomerNo);
        SalesHeader.Modify(true);

        BETFNOrderType.SetRange(Type, BETFNOrderType.Type::Sale);
        BETFNOrderType.SetRange("Check Availability", false);
        BETFNOrderType.SetLoadFields("Code");
        if not BETFNOrderType.FindLast() then
            exit;
        SalesHeader."BET FN Order Type Variable" := BETFNOrderType.Code;
        SalesHeader."BET FN Order Season" := SeasonModule.CreateSeasonSpringSummerInYear2024();
        SalesHeader.Validate("Location Code", LocationCode);
        SalesHeader.Validate("Shipment Date", CalcDate(ShipDateFormula, WorkDate()));
        SalesHeader.Modify(true);
    end;

    local procedure ReleaseSalesOrder(var SalesHeader: Record "Sales Header")
    var
        ReleaseSalesDocument: Codeunit "Release Sales Document";
    begin
        ReleaseSalesDocument.PerformManualRelease(SalesHeader);
    end;

    local procedure CreateSalesLine(SalesHeader: Record "Sales Header"; ItemNo: Code[20]; VariantCode: Code[10]; Qty: Decimal)
    var
        SalesLine: Record "Sales Line";
        RecordRef: RecordRef;
    begin
        SalesLine.Init();
        SalesLine."Document Type" := SalesHeader."Document Type";
        SalesLine."Document No." := SalesHeader."No.";
        RecordRef.GetTable(SalesLine);
        SalesLine."Line No." := LibraryUtility.GetNewLineNo(RecordRef, SalesLine.FieldNo("Line No."));
        SalesLine.Validate(Type, SalesLine.Type::Item);
        SalesLine.Validate("No.", ItemNo);
        SalesLine.Validate("Variant Code", VariantCode);
        SalesLine.Validate(Quantity, Qty);
        SalesLine.Insert(true);
    end;

    local procedure ExistsSalesOrderForScenario(CustomerCode: Code[20]; ItemNo: Code[20]): Boolean
    var
        SalesHeader: Record "Sales Header";
        SalesLine: Record "Sales Line";
    begin
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("Sell-to Customer No.", CustomerCode);
        SalesHeader.SetLoadFields("No.");
        if not SalesHeader.FindSet() then
            exit(false);

        repeat
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            SalesLine.SetRange(Type, SalesLine.Type::Item);
            SalesLine.SetRange("No.", ItemNo);
            if not SalesLine.IsEmpty() then
                exit(true);
            SalesLine.Reset();
        until SalesHeader.Next() = 0;

        exit(false);
    end;
}
