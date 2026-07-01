/// <summary>
/// [receipt-book]
/// Modules:
/// </summary>
codeunit 5407828 "BET FN Production Order Funct"
{
    Access = Public;
    Permissions = tabledata Family = r,
        tabledata Item = r,
        tabledata "Sales Header" = r;

    procedure ValidateSourceNoFashion(var ProductionOrder: Record "Production Order"; xProductionOrder: Record "Production Order")
    var
        Family_LT: Record Family;
        Item_LT: Record Item;
        SalesHeader_LT: Record "Sales Header";
        DimensionManagement: Codeunit DimensionManagement;
        DimSource: List of [Dictionary of [Integer, Code[20]]];
    begin
        // Fashion..
        if ProductionOrder."Source No." <> xProductionOrder."Source No." then
            ProductionOrder.CheckProdOrderStatus(CopyStr(ProductionOrder.FieldCaption("Source No."), 1, 80));

        if ProductionOrder."Source No." = '' then
            exit;

        case ProductionOrder."Source Type" of
            ProductionOrder."Source Type"::Item:
                begin
                    Item_LT.Get(ProductionOrder."Source No.");
                    Item_LT.TestField(Blocked, false);
                    ProductionOrder.Description := Item_LT.Description;
                    ProductionOrder."Description 2" := Item_LT."Description 2";
                    ProductionOrder."Routing No." := Item_LT."Routing No.";
                    ProductionOrder."Inventory Posting Group" := Item_LT."Inventory Posting Group";
                    ProductionOrder."Gen. Prod. Posting Group" := Item_LT."Gen. Prod. Posting Group";
                    ProductionOrder."Unit Cost" := Item_LT."Unit Cost";
                    DimensionManagement.AddDimSource(DimSource, Database::Item, ProductionOrder."Source No.", true);
                    ProductionOrder.CreateDim(DimSource);
                end;
            ProductionOrder."Source Type"::Family:
                begin
                    Family_LT.Get(ProductionOrder."Source No.");
                    ProductionOrder.Description := Family_LT.Description;
                    ProductionOrder."Description 2" := Family_LT."Description 2";
                    ProductionOrder."Routing No." := Family_LT."Routing No.";
                    ProductionOrder."Inventory Posting Group" := '';
                    ProductionOrder."Gen. Prod. Posting Group" := '';
                    ProductionOrder."Unit Cost" := 0;
                end;
            ProductionOrder."Source Type"::"Sales Header":
                begin
                    if ProductionOrder.Status = ProductionOrder.Status::Simulated then
                        SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Quote, ProductionOrder."Source No.")
                    else
                        SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, ProductionOrder."Source No.");
                    ProductionOrder.Description := SalesHeader_LT."Ship-to Name";
                    ProductionOrder."Description 2" := SalesHeader_LT."Ship-to Name 2";
                    ProductionOrder."Routing No." := '';
                    ProductionOrder."Inventory Posting Group" := '';
                    ProductionOrder."Gen. Prod. Posting Group" := '';
                    ProductionOrder."Gen. Bus. Posting Group" := SalesHeader_LT."Gen. Bus. Posting Group";
                    ProductionOrder."Unit Cost" := 0;
                    ProductionOrder."Location Code" := SalesHeader_LT."Location Code";
                    ProductionOrder."Due Date" := SalesHeader_LT."Shipment Date";
                    ProductionOrder."Ending Date-Time" := CreateDateTime(SalesHeader_LT."Shipment Date", 0T);
                end;
        end;
        ProductionOrder.Validate(Description);
        ProductionOrder.InitRecord();
        ProductionOrder.UpdateDatetime();
    end;
}
