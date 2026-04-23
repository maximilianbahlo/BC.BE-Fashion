/// <summary>
/// [freight-costs]
/// Modules: 
/// </summary>
codeunit 5079204 "BET FN Warehouse Frt Cst Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Posted Whse Add Cst" = rmi,
                      tabledata "BET FN Ship. Cost" = r,
                      tabledata "BET FN Warehouse Add Cst" = rid,
                      tabledata "Customer" = r,
                      tabledata "Posted Whse. Shipment Header" = r,
                      tabledata "Resource" = r,
                      tabledata "Sales Header" = rm,
                      tabledata "Sales Line" = rmi,
                      tabledata "Shipment Method" = r,
                      tabledata "Shipping Agent" = r,
                      tabledata "Warehouse Shipment Header" = r;

    procedure CreatePostedWhseAdditionalCosts(WhseShipmentNo_P: Code[20]; PostedWhseShipmentNo_P: Code[20])
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
        WhseAdditionalCosts_LT: Record "BET FN Warehouse Add Cst";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreatePostedWhseAdditionalCosts(WhseShipmentNo_P, PostedWhseShipmentNo_P, IsHandled);
        if IsHandled then
            exit;

        WhseAdditionalCosts_LT.Reset();
        WhseAdditionalCosts_LT.SetCurrentKey("Warehouse Shipment No.");
        WhseAdditionalCosts_LT.SetRange("Warehouse Shipment No.", WhseShipmentNo_P);
        if WhseAdditionalCosts_LT.Find('-') then
            repeat
                Clear(PostedWhseAdditionalCosts_LT);
                PostedWhseAdditionalCosts_LT.Init();
                PostedWhseAdditionalCosts_LT.TransferFields(WhseAdditionalCosts_LT);

                PostedWhseAdditionalCosts_LT."Warehouse Shipment No" := WhseAdditionalCosts_LT."Warehouse Shipment No.";
                PostedWhseAdditionalCosts_LT."Posted Warehouse Shipment No." := PostedWhseShipmentNo_P;
                PostedWhseAdditionalCosts_LT.Insert();

                WhseAdditionalCosts_LT.Delete(true);
            until WhseAdditionalCosts_LT.Next() = 0;
    end;

    local procedure SetFreightCostErrorOnSalesHeader(SalesHeader_PT: Record "Sales Header")
    var
        ShipmentMethod_LT: Record "Shipment Method";
    begin
        if SalesHeader_PT."Shipment Method Code" = '' then
            exit;

        ShipmentMethod_LT.Get(SalesHeader_PT."Shipment Method Code");
        if ShipmentMethod_LT."BET FN Calculate Freight" then begin
            SalesHeader_PT."BET FN Need Freight Cost Check" := true;
            SalesHeader_PT.Modify();
        end;
    end;

    procedure FreightCostsCalculation(SalesHeader_PT: Record "Sales Header"; var PostWhsShipHeader_PTT: Record "Posted Whse. Shipment Header" temporary)
    var
        PostedWhsShipHeader_LT: Record "Posted Whse. Shipment Header";
    begin
        PostWhsShipHeader_PTT.Reset();
        if PostWhsShipHeader_PTT.Find('-') then
            repeat
                PostedWhsShipHeader_LT.Get(PostWhsShipHeader_PTT."No.");
                PostedWhsShipHeader_LT.TestField("BET FN Currency Code", SalesHeader_PT."Currency Code"); // Muss gleich sein
                if CheckFreightCostExists(Database::"Posted Whse. Shipment Header", PostedWhsShipHeader_LT."No.") then
                    CreateFreightCostSalesOrderLines(SalesHeader_PT, PostedWhsShipHeader_LT)
                else
                    SetFreightCostErrorOnSalesHeader(SalesHeader_PT);
            until PostWhsShipHeader_PTT.Next() = 0;
    end;

    local procedure CreateFreightCostSalesOrderLines(SalesHeader_PT: Record "Sales Header"; PostWhsShipHeader_PT: Record "Posted Whse. Shipment Header")
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
        SalesLine_LT: Record "Sales Line";
        EmptyUnitPriceOrQty_L: Boolean;
        QtyOpenToInvoice_L: Decimal;
        NextLineNo_L: Integer;
        QuantityToInvoiceIsLessThanOneErr: Label 'Quantity to Invoice is <=0.', Comment = '%1';
    begin
        PostedWhseAdditionalCosts_LT.Reset();
        PostedWhseAdditionalCosts_LT.SetRange("Posted Warehouse Shipment No.", PostWhsShipHeader_PT."No.");
        PostedWhseAdditionalCosts_LT.SetRange("Complete in Invoice", false);
        if PostedWhseAdditionalCosts_LT.IsEmpty() then
            exit;

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange("BET FN Posted Whse Shpt No", PostWhsShipHeader_PT."No.");
        if SalesLine_LT.FindLast() then
            NextLineNo_L := SalesLine_LT."Line No.";

        Clear(EmptyUnitPriceOrQty_L);
        PostedWhseAdditionalCosts_LT.FindSet(true);
        repeat
            //Prüfung das Menge noch offen ist.
            QtyOpenToInvoice_L := PostedWhseAdditionalCosts_LT.Quantity - PostedWhseAdditionalCosts_LT."Quantity in Invoice";
            if QtyOpenToInvoice_L <= 0 then
                Error(QuantityToInvoiceIsLessThanOneErr);

            NextLineNo_L += 1;

            SalesLine_LT.Init();
            SalesLine_LT."Document Type" := SalesHeader_PT."Document Type";
            SalesLine_LT."Document No." := SalesHeader_PT."No.";
            SalesLine_LT."Line No." := NextLineNo_L;
            SalesLine_LT.Validate(Type, SalesLine_LT.Type::Resource);
            SalesLine_LT.Insert(true);

            SalesLine_LT.Validate("No.", PostedWhseAdditionalCosts_LT.Resource);
            if PostedWhseAdditionalCosts_LT."Resource Description" <> '' then
                SalesLine_LT.Description := PostedWhseAdditionalCosts_LT."Resource Description";

            SalesLine_LT.Validate(Quantity, QtyOpenToInvoice_L);
            SalesLine_LT.Validate("Unit Price", PostedWhseAdditionalCosts_LT."Unit Price");
            SalesLine_LT."BET FN Posted Whse Shpt No" := PostWhsShipHeader_PT."No.";
            SalesLine_LT."BET FN Post Whse Shpt FrtCstLn" := PostedWhseAdditionalCosts_LT."Line No.";
            SalesLine_LT.Modify(true);

            PostedWhseAdditionalCosts_LT.Validate("Quantity in Invoice", PostedWhseAdditionalCosts_LT."Quantity in Invoice" + QtyOpenToInvoice_L);
            PostedWhseAdditionalCosts_LT.Modify();

            if not EmptyUnitPriceOrQty_L then
                EmptyUnitPriceOrQty_L := (PostedWhseAdditionalCosts_LT.Quantity = 0) or (PostedWhseAdditionalCosts_LT."Unit Price" = 0);

        until PostedWhseAdditionalCosts_LT.Next() = 0;

        // Wenn WA Frachtkosten existieren, prüfen, ob Menge und VK-Preis vorhanden sind. Sonst Fehler auf Kopf schreiben.
        if EmptyUnitPriceOrQty_L then
            SetFreightCostErrorOnSalesHeader(SalesHeader_PT);
    end;

    procedure UpdateInvQtyInPostedWhseAdditionalCosts(SalesInvoiceLine_PT: Record "Sales Invoice Line")
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
    begin
        // Aufruf in C80
        if SalesInvoiceLine_PT.Type <> SalesInvoiceLine_PT.Type::Resource then
            exit;

        if SalesInvoiceLine_PT."BET FN Posted Whse Shpt No" = '' then
            exit;

        if SalesInvoiceLine_PT."BET FN Post Whse Shpt FrtCstLn" = 0 then
            exit;

        if not PostedWhseAdditionalCosts_LT.Get(SalesInvoiceLine_PT."BET FN Posted Whse Shpt No", SalesInvoiceLine_PT."BET FN Post Whse Shpt FrtCstLn") then
            exit;


        PostedWhseAdditionalCosts_LT."Quantity Invoiced" := PostedWhseAdditionalCosts_LT."Quantity Invoiced" + SalesInvoiceLine_PT.Quantity;
        PostedWhseAdditionalCosts_LT.Modify();
    end;

    procedure UpdateQtyInInvInPostedWhseAdditionalCostsDelete(SalesLine_PT: Record "Sales Line")
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
    begin
        //Aufruf T37
        //Menge in Rechnung auf Frachtkosten setzen
        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."BET FN Posted Whse Shpt No" <> '') and (SalesLine_PT."BET FN Post Whse Shpt FrtCstLn" <> 0) then begin
            PostedWhseAdditionalCosts_LT.ReadIsolation := PostedWhseAdditionalCosts_LT.ReadIsolation::UpdLock;

            if PostedWhseAdditionalCosts_LT.Get(SalesLine_PT."BET FN Posted Whse Shpt No", SalesLine_PT."BET FN Post Whse Shpt FrtCstLn") then begin
                PostedWhseAdditionalCosts_LT.Validate("Quantity in Invoice", PostedWhseAdditionalCosts_LT."Quantity in Invoice" - SalesLine_PT.Quantity);

                if PostedWhseAdditionalCosts_LT."Quantity in Invoice" < 0 then
                    PostedWhseAdditionalCosts_LT.Validate("Quantity in Invoice", 0);

                PostedWhseAdditionalCosts_LT.Modify();
            end;
        end;
    end;

    procedure UpdateQtyInInvInPostedWhseAdditionalCostsChange(SalesLine_PT: Record "Sales Line"; XRecSalesLine_PT: Record "Sales Line")
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
        IsHandled: Boolean;
        MustBeNegativeErr: Label 'must be negative';
        MustBePositiveErr: Label 'must be positive';
        YouCannotChargeMoreThanErr: Label 'You cannot charge more than %1 units.', Comment = '%1';
    begin
        //Aufruf T37
        //Prüfung Frachtkostenmenge (Menge in Rechnung ändern)
        OnBeforeUpdateQtyInInvInPostedWhseAdditionalCostsChange(SalesLine_PT, IsHandled);
        if IsHandled then
            exit;

        if (SalesLine_PT."Document Type" = SalesLine_PT."Document Type"::Invoice) and (SalesLine_PT."BET FN Posted Whse Shpt No" <> '') and (SalesLine_PT."BET FN Post Whse Shpt FrtCstLn" <> 0) and
          PostedWhseAdditionalCosts_LT.Get(SalesLine_PT."BET FN Posted Whse Shpt No", SalesLine_PT."BET FN Post Whse Shpt FrtCstLn") then begin
            if PostedWhseAdditionalCosts_LT.Quantity < 0 then begin
                if SalesLine_PT.Quantity > 0 then
                    SalesLine_PT.FieldError(Quantity, MustBeNegativeErr);
                if (PostedWhseAdditionalCosts_LT.Quantity + Abs(PostedWhseAdditionalCosts_LT."Quantity in Invoice" - XRecSalesLine_PT.Quantity + SalesLine_PT.Quantity)) > 0 then
                    Error(YouCannotChargeMoreThanErr,
                      PostedWhseAdditionalCosts_LT.Quantity + Abs(PostedWhseAdditionalCosts_LT."Quantity in Invoice" - XRecSalesLine_PT.Quantity));
            end else begin
                if SalesLine_PT.Quantity < 0 then
                    SalesLine_PT.FieldError(Quantity, MustBePositiveErr);
                if (PostedWhseAdditionalCosts_LT.Quantity - (PostedWhseAdditionalCosts_LT."Quantity in Invoice" - XRecSalesLine_PT.Quantity + SalesLine_PT.Quantity)) < 0 then
                    Error(YouCannotChargeMoreThanErr,
                      PostedWhseAdditionalCosts_LT.Quantity - (PostedWhseAdditionalCosts_LT."Quantity in Invoice" - XRecSalesLine_PT.Quantity));
            end;
            PostedWhseAdditionalCosts_LT.Validate("Quantity in Invoice", PostedWhseAdditionalCosts_LT."Quantity in Invoice" - XRecSalesLine_PT.Quantity + SalesLine_PT.Quantity);
            PostedWhseAdditionalCosts_LT.Modify();
        end;
    end;

    procedure CheckFreightCostExists(Type_P: Integer; WhseDocument_P: Code[20]): Boolean
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        ShipmentMethod_LT: Record "Shipment Method";
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        FreightCostInSalesOrder_L: Boolean;
        FreightCostInWhseFreightCost_L: Boolean;
        TypeIsNotDefinedErr: Label 'Type %1 is not defined.', Comment = '%1';
        Result, IsHandled : Boolean;
    begin
        IsHandled := false;
        OnBeforeCheckFreightCostExists(Type_P, WhseDocument_P, Result, IsHandled);
        if IsHandled then
            exit(Result);

        //Existieren Frachtkosten
        //Abfrage vom WA oder geb. WA
        case Type_P of
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShipmentHeader_LT.Get(WhseDocument_P);
                    //ShipmentMethod_LT.Get(PostedWhseShipmentHeader_LT."Shipment Method Code");
                    if not ShipmentMethod_LT.Get(PostedWhseShipmentHeader_LT."Shipment Method Code")
                      then
                        exit(false);
                    if not ShipmentMethod_LT."BET FN Calculate Freight" then
                        exit(false);
                    ShippingAgent_LT.Get(PostedWhseShipmentHeader_LT."Shipping Agent Code");
                    ShippingAgent_LT.TestField("BET FN Resource No");
                end;
            Database::"Warehouse Shipment Header":
                begin
                    WarehouseShipmentHeader_LT.Get(WhseDocument_P);
                    //ShipmentMethod_LT.Get(WarehouseShipmentHeader_LT."Shipment Method Code");
                    if not ShipmentMethod_LT.Get(WarehouseShipmentHeader_LT."Shipment Method Code") then
                        exit(false);
                    if not ShipmentMethod_LT."BET FN Calculate Freight" then
                        exit(false);
                    ShippingAgent_LT.Get(WarehouseShipmentHeader_LT."Shipping Agent Code");
                    ShippingAgent_LT.TestField("BET FN Resource No");
                end;
            else
                Error(TypeIsNotDefinedErr, Type_P);
        end;

        //Existiert Fracht im Auftrag? (Resource am Zusteller)
        FreightCostInSalesOrder_L := CheckExistsResourceFromWhseDocumentInSalesOrder(Type_P, WhseDocument_P, ShippingAgent_LT."BET FN Resource No");
        if FreightCostInSalesOrder_L then
            exit(true);

        //Existiert Fracht im WA Frachtkosten (geb.?)?
        FreightCostInWhseFreightCost_L := CheckExistsWhseFreightCosts(Type_P, WhseDocument_P);
        if FreightCostInWhseFreightCost_L then
            exit(true);

        exit(false);
    end;

    local procedure CheckExistsResourceFromWhseDocumentInSalesOrder(Type_P: Integer; WhseDocument_P: Code[20]; ResourceNo_P: Code[20]): Boolean
    var
        SalesOrdersperPostWhsShip_LQ: Query "BET FN SalesOrds Post WhseShpt";
        SalesOrdersperWhsShip_LQ: Query "BET FN SalesOrds WhseShpt ";
    begin
        case Type_P of
            Database::"Posted Whse. Shipment Header":
                begin
                    Clear(SalesOrdersperPostWhsShip_LQ);
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_WhsShipmentNo, WhseDocument_P);
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_Source_Type, Database::"Sales Line");
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_Type_SalesLine, Enum::"Sales Line Type"::Resource);
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_No_SalesLine, ResourceNo_P);
                    if SalesOrdersperPostWhsShip_LQ.Open() then
                        if SalesOrdersperPostWhsShip_LQ.Read() then begin
                            SalesOrdersperPostWhsShip_LQ.Close();
                            exit(true);
                        end;
                end;

            Database::"Warehouse Shipment Header":
                begin
                    Clear(SalesOrdersperWhsShip_LQ);
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_PostedWhsShipmentNo, WhseDocument_P);
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_Source_Type, Database::"Sales Line");
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_Type_SalesLine, Enum::"Sales Line Type"::Resource);
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_No_SalesLine, ResourceNo_P);
                    if SalesOrdersperWhsShip_LQ.Open() then
                        if SalesOrdersperWhsShip_LQ.Read() then begin
                            SalesOrdersperWhsShip_LQ.Close();
                            exit(true);
                        end;
                end;
        end;

        exit(false);
    end;

    local procedure CheckExistsWhseFreightCosts(Type_P: Integer; WhseDocument_P: Code[20]): Boolean
    var
        PostedWhseAdditionalCosts_LT: Record "BET FN Posted Whse Add Cst";
        WhseAdditionalCosts_LT: Record "BET FN Warehouse Add Cst";
    begin
        case Type_P of
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseAdditionalCosts_LT.Reset();
                    PostedWhseAdditionalCosts_LT.SetCurrentKey("Posted Warehouse Shipment No.", "Line No.");
                    PostedWhseAdditionalCosts_LT.SetRange("Posted Warehouse Shipment No.", WhseDocument_P);
                    PostedWhseAdditionalCosts_LT.SetRange("Is Freight", true);
                    if not PostedWhseAdditionalCosts_LT.IsEmpty() then
                        exit(true);
                end;

            Database::"Warehouse Shipment Header":
                begin
                    WhseAdditionalCosts_LT.Reset();
                    WhseAdditionalCosts_LT.SetCurrentKey("Warehouse Shipment No.", "Line No.");
                    WhseAdditionalCosts_LT.SetRange("Warehouse Shipment No.", WhseDocument_P);
                    WhseAdditionalCosts_LT.SetRange("Is Freight", true);
                    if not WhseAdditionalCosts_LT.IsEmpty() then
                        exit(true);
                end;
        end;

        exit(false);
    end;

    local procedure CheckFreightCostFromWebshop(Type_P: Integer; WhseDocument_P: Code[20]): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
        SalesOrdersperPostWhsShip_LQ: Query "BET FN SalesOrds Post WhseShpt";
        SalesOrdersperWhsShip_LQ: Query "BET FN SalesOrds WhseShpt ";
    begin
        //Fracht vom Webshop Kennzeichen prüfen
        //Falls eine Aktion im Shop und keine Fracht, dann darf keine Fracht berechnet werden

        case Type_P of
            Database::"Posted Whse. Shipment Header":
                begin
                    Clear(SalesOrdersperPostWhsShip_LQ);
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_WhsShipmentNo, WhseDocument_P);
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_Source_Type, Database::"Sales Line");
                    SalesOrdersperPostWhsShip_LQ.SetRange(Filter_Type_SalesLine, Enum::"Sales Line Type"::Resource);
                    if SalesOrdersperPostWhsShip_LQ.Open() then
                        while SalesOrdersperPostWhsShip_LQ.Read() do
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesOrdersperPostWhsShip_LQ.Source_No) and SalesHeader_LT."BET FN Freight Cost From Shop" then begin
                                SalesOrdersperPostWhsShip_LQ.Close();
                                exit(true);
                            end;
                end;

            Database::"Warehouse Shipment Header":
                begin
                    Clear(SalesOrdersperWhsShip_LQ);
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_PostedWhsShipmentNo, WhseDocument_P);
                    SalesOrdersperWhsShip_LQ.SetRange(Filter_Source_Type, Database::"Sales Line");
                    if SalesOrdersperWhsShip_LQ.Open() then
                        while SalesOrdersperWhsShip_LQ.Read() do
                            if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesOrdersperWhsShip_LQ.Source_No) and SalesHeader_LT."BET FN Freight Cost From Shop" then begin
                                SalesOrdersperWhsShip_LQ.Close();
                                exit(true);
                            end;
                end;
        end;

        exit(false);
    end;

    procedure CalculateFreightFromWhseDocument(Type_P: Integer; WhseDocument_P: Code[20])
    begin
        //Aufruf C5763
        //Abfrage vom WA oder geb. WA möglich (aktuell WA)
        case Type_P of
            Database::"Warehouse Shipment Header":
                if ToCalculateFreightCosts(Type_P, WhseDocument_P) then
                    StartCalculateFreightCosts(Type_P, WhseDocument_P);
        end;
    end;

    local procedure ToCalculateFreightCosts(Type_P: Integer; WhseDocument_P: Code[20]): Boolean
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        ShipmentMethod_LT: Record "Shipment Method";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        CalculateFreightCosts: Boolean;
        IsHandled: Boolean;
    begin
        OnBeforeToCalculateFreightCosts(Type_P, WhseDocument_P, CalculateFreightCosts, IsHandled);
        if IsHandled then
            exit(CalculateFreightCosts);

        case Type_P of
            Database::"Posted Whse. Shipment Header":
                begin
                    PostedWhseShipmentHeader_LT.Get(WhseDocument_P);
                    if PostedWhseShipmentHeader_LT."Shipment Method Code" = '' then
                        exit(false);
                    ShipmentMethod_LT.Get(PostedWhseShipmentHeader_LT."Shipment Method Code");
                    if not ShipmentMethod_LT."BET FN Calculate Freight" then
                        exit(false);
                end;

            Database::"Warehouse Shipment Header":
                begin
                    WarehouseShipmentHeader_LT.Get(WhseDocument_P);
                    if WarehouseShipmentHeader_LT."Shipment Method Code" = '' then
                        exit(false);
                    ShipmentMethod_LT.Get(WarehouseShipmentHeader_LT."Shipment Method Code");
                    if not ShipmentMethod_LT."BET FN Calculate Freight" then
                        exit(false);
                end;
        end;

        //Prüfen, ob Frachtkosten vom Shop kommen
        if CheckFreightCostFromWebshop(Type_P, WhseDocument_P) then
            exit(false);

        //Prüfung ob Frachtkostentabelle gefüllt ist oder eine Resource (Fracht) im Auftrag vorhanden ist
        if CheckFreightCostExists(Type_P, WhseDocument_P) then
            exit(false);

        exit(true);
    end;

    local procedure StartCalculateFreightCosts(Type_P: Integer; WhseDocument_P: Code[20])
    var
        WhseAdditionalCosts_LT: Record "BET FN Warehouse Add Cst";
        Customer_LT: Record Customer;
        ShippingAgent_LT: Record "Shipping Agent";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        GetShipmentperCalcTypes_LQ: Query "BET FN Get Shipment Calc Types";
        GetShipmentperShippingUnits_LQ: Query "BET FN Get Shipment Shpg Ut";
        FindShippingCosts_L: Boolean;
        IsHandled: Boolean;
        TotalFreightCost_L: Decimal;
        TotalVolume_L: Decimal;
        TotalWeight_L: Decimal;
        NextLineNo_L: Integer;
        NoOfPackages_L: Integer;
        Description_L: Text[50];
    begin
        IsHandled := false;
        OnBeforeStartCalculateFreightCosts(Type_P, WhseDocument_P, IsHandled);
        if IsHandled then
            exit;

        //Aktuell wird beim Warenausgang die Frachttabelle zusätzlich von den Paketen gefüllt. Im Projekt kann das auch geb. WA umgestellt werden
        case Type_P of
            Database::"Warehouse Shipment Header":
                begin

                    WarehouseShipmentHeader_LT.Get(WhseDocument_P);
                    ShippingAgent_LT.Get(WarehouseShipmentHeader_LT."Shipping Agent Code");
                    ShippingAgent_LT.TestField("BET FN Resource No");
                    Customer_LT.Get(WarehouseShipmentHeader_LT."BET FN Destination No");

                    WhseAdditionalCosts_LT.Reset();
                    WhseAdditionalCosts_LT.SetRange("Warehouse Shipment No.", WarehouseShipmentHeader_LT."No.");
                    if WhseAdditionalCosts_LT.FindLast() then
                        NextLineNo_L := WhseAdditionalCosts_LT."Line No.";


                    //Pro Lieferung Calc. Basis and Calc Type holen --> nach dieser Gruppieren --> wird dann die WA Frachtkostentabelle geschrieben
                    Clear(GetShipmentperCalcTypes_LQ);
                    GetShipmentperCalcTypes_LQ.SetRange(FilterShipment_No, WhseDocument_P);
                    if GetShipmentperCalcTypes_LQ.Open() then
                        while GetShipmentperCalcTypes_LQ.Read() do
                            case GetShipmentperCalcTypes_LQ.Type_of_Calculation of
                                //Gewicht und Volumen verhalten sich gleich
                                GetShipmentperCalcTypes_LQ.Type_of_Calculation::Weight, GetShipmentperCalcTypes_LQ.Type_of_Calculation::Volume:
                                    begin
                                        GetFreightCosts(GetShipmentperCalcTypes_LQ,
                                                        WarehouseShipmentHeader_LT."Shipping Agent Code",
                                                        WarehouseShipmentHeader_LT."Shipping Agent Service Code",
                                                        WarehouseShipmentHeader_LT."BET FN Currency Code",
                                                        '',//Shipping Unit wird hier nicht verwendet
                                                        NoOfPackages_L,
                                                        TotalWeight_L,
                                                        TotalVolume_L,
                                                        TotalFreightCost_L,
                                                        FindShippingCosts_L
                                                        );

                                        //Fracht auch mit 0 eintragen, falls kein Wert in der Einrichtung gefunden
                                        NextLineNo_L += 10000;
                                        IsHandled := false;

                                        OnBeforeGetDescriptions(Type_P, WhseDocument_P, IsHandled);
                                        if not IsHandled then
                                            case GetShipmentperCalcTypes_LQ.Type_of_Calculation of
                                                GetShipmentperCalcTypes_LQ.Type_of_Calculation::Weight:
                                                    GetDescriptions(Customer_LT."Language Code", Format(NoOfPackages_L), Format(TotalWeight_L), GetShipmentperCalcTypes_LQ, Description_L);
                                                GetShipmentperCalcTypes_LQ.Type_of_Calculation::Volume:
                                                    GetDescriptions(Customer_LT."Language Code", Format(NoOfPackages_L), Format(TotalVolume_L), GetShipmentperCalcTypes_LQ, Description_L);
                                            end;

                                        InsertWhseFreightCost(GetShipmentperCalcTypes_LQ.Shipment_No,       //WA Nr.
                                                              NextLineNo_L,                                 //Zeilennr.
                                                              ShippingAgent_LT."BET FN Resource No",              //Ressource
                                                              Description_L,                                //Beschreibungtext
                                                              1,                                            //Menge
                                                              TotalFreightCost_L                            //VK Preis
                                                              );
                                    end;
                                //nach Versandeinheit gruppieren
                                GetShipmentperCalcTypes_LQ.Type_of_Calculation::"No. of Shipping Units":
                                    begin
                                        Clear(GetShipmentperShippingUnits_LQ);
                                        GetShipmentperShippingUnits_LQ.SetRange(FilterShipment_No, GetShipmentperCalcTypes_LQ.Shipment_No);
                                        GetShipmentperShippingUnits_LQ.SetRange(FilteType_of_Calculation, GetShipmentperCalcTypes_LQ.Type_of_Calculation);
                                        GetShipmentperShippingUnits_LQ.SetRange(FilterBasis_of_Calculation, GetShipmentperCalcTypes_LQ.Basis_of_Calculation);

                                        GetShipmentperShippingUnits_LQ.Open();
                                        while GetShipmentperShippingUnits_LQ.Read() do begin
                                            GetFreightCosts(GetShipmentperCalcTypes_LQ,
                                                            WarehouseShipmentHeader_LT."Shipping Agent Code",
                                                            WarehouseShipmentHeader_LT."Shipping Agent Service Code",
                                                            WarehouseShipmentHeader_LT."BET FN Currency Code",
                                                            GetShipmentperShippingUnits_LQ.Shipping_Unit,
                                                            NoOfPackages_L,
                                                            TotalWeight_L,
                                                            TotalVolume_L,
                                                            TotalFreightCost_L,
                                                            FindShippingCosts_L
                                                            );


                                            //Fracht auch mit 0 eintragen, falls kein Wert in der Einrichtung gefunden
                                            NextLineNo_L += 10000;

                                            case GetShipmentperCalcTypes_LQ.Type_of_Calculation of
                                                GetShipmentperCalcTypes_LQ.Type_of_Calculation::"No. of Shipping Units":
                                                    GetDescriptions(Customer_LT."Language Code", GetShipmentperShippingUnits_LQ.Shipping_Unit, Format(TotalWeight_L), GetShipmentperCalcTypes_LQ, Description_L);
                                            end;

                                            InsertWhseFreightCost(GetShipmentperCalcTypes_LQ.Shipment_No,       //WA Nr.
                                                                  NextLineNo_L,                                 //Zeilennr.
                                                                  ShippingAgent_LT."BET FN Resource No",              //Ressource
                                                                  Description_L,                                //Beschreibungtext
                                                                  1,                                            //Menge
                                                                  TotalFreightCost_L                            //VK Preis
                                                                  );

                                        end;
                                    end;
                                else
                                    OnCalcFreightCostsCaseElseTypeOfCalc(GetShipmentperCalcTypes_LQ, GetShipmentperShippingUnits_LQ, Customer_LT, ShippingAgent_LT."BET FN Resource No", Description_L, TotalFreightCost_L, TotalWeight_L, NextLineNo_L);
                            end;
                end;
        end;
    end;

    local procedure GetFreightCosts(GetShipmentperCalcTypes_PQ: Query "BET FN Get Shipment Calc Types"; ShippingAgentCode_P: Code[10]; ShippingAgentServiceCode_P: Code[10]; CurrencyCode_P: Code[10]; ShippingUnit_P: Code[10]; var NoOfPackages_P: Integer; var TotalWeight_P: Decimal; var TotalVolume_P: Decimal; var TotalFreightCost_P: Decimal; var FindShippingCosts_P: Boolean)
    var
        ShippingCost_LT: Record "BET FN Ship. Cost";
        GetPackagesperShipment_LQ: Query "BET FN Get Packages Per Shpt";
        GetShipmentperShippingUnits_LQ: Query "BET FN Get Shipment Shpg Ut";
        FindShippingCosts_L: Boolean;
        IsHandled: Boolean;
        CombinationIsNotInUseErr: Label 'Diese Kombination wird nicht verwendet.';
    begin
        IsHandled := false;
        OnBeforeGetFreightCosts(GetShipmentperCalcTypes_PQ, ShippingAgentCode_P, ShippingAgentServiceCode_P, CurrencyCode_P, ShippingUnit_P, NoOfPackages_P, TotalWeight_P, TotalVolume_P, TotalFreightCost_P, FindShippingCosts_P, IsHandled);
        if IsHandled then
            exit;

        Clear(TotalFreightCost_P);
        case GetShipmentperCalcTypes_PQ.Basis_of_Calculation of
            //Pro Paket
            GetShipmentperCalcTypes_PQ.Basis_of_Calculation::"Per Shipping Unit":

                case GetShipmentperCalcTypes_PQ.Type_of_Calculation of
                    //Volume und Paket verhalten sich gleich
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::Weight, GetShipmentperCalcTypes_PQ.Type_of_Calculation::Volume:
                        begin
                            Clear(GetPackagesperShipment_LQ);
                            GetPackagesperShipment_LQ.SetRange(FilterShipment_No, GetShipmentperCalcTypes_PQ.Shipment_No);
                            GetPackagesperShipment_LQ.SetRange(FilteType_of_Calculation, GetShipmentperCalcTypes_PQ.Type_of_Calculation);
                            GetPackagesperShipment_LQ.SetRange(FilterBasis_of_Calculation, GetShipmentperCalcTypes_PQ.Basis_of_Calculation);

                            GetPackagesperShipment_LQ.Open();
                            Clear(TotalWeight_P);
                            Clear(NoOfPackages_P);
                            Clear(TotalVolume_P);
                            while GetPackagesperShipment_LQ.Read() do begin
                                TotalWeight_P := TotalWeight_P + GetPackagesperShipment_LQ.Sum_Weight;
                                TotalVolume_P := TotalVolume_P + GetPackagesperShipment_LQ.Sum_Volume;
                                NoOfPackages_P := NoOfPackages_P + 1;

                                ShippingCost_LT.Reset();
                                ShippingCost_LT.SetRange("Type of Calculation", GetPackagesperShipment_LQ.Type_of_Calculation);
                                ShippingCost_LT.SetRange("Shipping Agent Code", ShippingAgentCode_P);
                                ShippingCost_LT.SetRange("Shipping Agent Service Code", ShippingAgentServiceCode_P);
                                ShippingCost_LT.SetRange("Country Code", GetPackagesperShipment_LQ.Ship_to_Country_Region_Code);
                                case GetPackagesperShipment_LQ.Type_of_Calculation of
                                    GetPackagesperShipment_LQ.Type_of_Calculation::Weight:
                                        ShippingCost_LT.SetFilter("Weightto/Volumeto/No.ofShUnit", '>=%1', GetPackagesperShipment_LQ.Sum_Weight);
                                    GetPackagesperShipment_LQ.Type_of_Calculation::Volume:
                                        ShippingCost_LT.SetFilter("Weightto/Volumeto/No.ofShUnit", '>=%1', GetPackagesperShipment_LQ.Sum_Volume);
                                end;
                                ShippingCost_LT.SetRange("Currency Code", CurrencyCode_P);

                                FindShippingCosts_L := ShippingCost_LT.FindFirst();
                                if FindShippingCosts_L then begin
                                    FindShippingCosts_P := FindShippingCosts_L;
                                    TotalFreightCost_P := TotalFreightCost_P + ShippingCost_LT.Costs;
                                end;
                            end;
                        end;

                    //Nach Versandeinheit gruppieren
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::"No. of Shipping Units":
                        begin
                            Clear(GetShipmentperShippingUnits_LQ);
                            GetShipmentperShippingUnits_LQ.SetRange(FilterShipment_No, GetShipmentperCalcTypes_PQ.Shipment_No);
                            GetShipmentperShippingUnits_LQ.SetRange(FilteType_of_Calculation, GetShipmentperCalcTypes_PQ.Type_of_Calculation);
                            GetShipmentperShippingUnits_LQ.SetRange(FilterBasis_of_Calculation, GetShipmentperCalcTypes_PQ.Basis_of_Calculation);
                            GetShipmentperShippingUnits_LQ.SetRange(FilterShipping_Unit, ShippingUnit_P);
                            GetShipmentperShippingUnits_LQ.Open();
                            Clear(TotalWeight_P);
                            Clear(NoOfPackages_P);
                            Clear(TotalVolume_P);

                            while GetShipmentperShippingUnits_LQ.Read() do begin
                                TotalWeight_P := TotalWeight_P + GetShipmentperShippingUnits_LQ.Sum_Weight;
                                TotalVolume_P := TotalVolume_P + GetShipmentperShippingUnits_LQ.Sum_Volume;
                                NoOfPackages_P := NoOfPackages_P + 1;

                                ShippingCost_LT.Reset();
                                ShippingCost_LT.SetRange("Type of Calculation", GetShipmentperShippingUnits_LQ.Type_of_Calculation);
                                ShippingCost_LT.SetRange("Shipping Agent Code", ShippingAgentCode_P);
                                ShippingCost_LT.SetRange("Shipping Agent Service Code", ShippingAgentServiceCode_P);
                                ShippingCost_LT.SetRange("Country Code", GetShipmentperShippingUnits_LQ.Ship_to_Country_Region_Code);
                                ShippingCost_LT.SetFilter("Weightto/Volumeto/No.ofShUnit", '>=%1', GetShipmentperShippingUnits_LQ.Count_);
                                ShippingCost_LT.SetRange("Currency Code", CurrencyCode_P);
                                ShippingCost_LT.SetRange("Shipping Unit", ShippingUnit_P);

                                FindShippingCosts_L := ShippingCost_LT.FindFirst();
                                if FindShippingCosts_L then begin
                                    FindShippingCosts_P := FindShippingCosts_L;
                                    TotalFreightCost_P := TotalFreightCost_P + ShippingCost_LT.Costs;
                                end;
                            end;
                        end;
                end;

            //Pro Sendung
            GetShipmentperCalcTypes_PQ.Basis_of_Calculation::"Per Shipping":
                begin
                    Clear(TotalWeight_P);
                    Clear(NoOfPackages_P);
                    Clear(TotalVolume_P);

                    TotalWeight_P := TotalWeight_P + GetShipmentperCalcTypes_PQ.Sum_Weight;
                    TotalVolume_P := TotalVolume_P + GetShipmentperCalcTypes_PQ.Sum_Volume;
                    NoOfPackages_P := GetShipmentperCalcTypes_PQ.Count_;

                    ShippingCost_LT.Reset();
                    ShippingCost_LT.SetRange("Type of Calculation", GetShipmentperCalcTypes_PQ.Type_of_Calculation);
                    ShippingCost_LT.SetRange("Shipping Agent Code", ShippingAgentCode_P);
                    ShippingCost_LT.SetRange("Shipping Agent Service Code", ShippingAgentServiceCode_P);
                    ShippingCost_LT.SetRange("Country Code", GetShipmentperCalcTypes_PQ.Ship_to_Country_Region_Code);
                    case GetShipmentperCalcTypes_PQ.Type_of_Calculation of
                        GetShipmentperCalcTypes_PQ.Type_of_Calculation::Weight:
                            ShippingCost_LT.SetFilter("Weightto/Volumeto/No.ofShUnit", '>=%1', GetShipmentperCalcTypes_PQ.Sum_Weight);
                        GetShipmentperCalcTypes_PQ.Type_of_Calculation::Volume:
                            ShippingCost_LT.SetFilter("Weightto/Volumeto/No.ofShUnit", '>=%1', GetShipmentperCalcTypes_PQ.Sum_Volume);
                        GetShipmentperCalcTypes_PQ.Type_of_Calculation::"No. of Shipping Units":
                            Error(CombinationIsNotInUseErr);
                    end;
                    ShippingCost_LT.SetRange("Currency Code", CurrencyCode_P);
                    FindShippingCosts_L := ShippingCost_LT.FindFirst();
                    if FindShippingCosts_L then begin
                        FindShippingCosts_P := FindShippingCosts_L;
                        TotalFreightCost_P := TotalFreightCost_P + ShippingCost_LT.Costs;
                    end;
                end;
        end;
    end;

    local procedure InsertWhseFreightCost(WarehouseShipmentNo_P: Code[20]; NextLineNo_P: Integer; Resource_P: Code[20]; ResourceDescription_P: Text[50]; Quantity_P: Decimal; UnitPrice_P: Decimal)
    var
        WhseAdditionalCosts_LT: Record "BET FN Warehouse Add Cst";
    begin
        WhseAdditionalCosts_LT.Init();
        WhseAdditionalCosts_LT."Warehouse Shipment No." := WarehouseShipmentNo_P;
        WhseAdditionalCosts_LT."Line No." := NextLineNo_P;
        WhseAdditionalCosts_LT.Validate(Resource, Resource_P);
        if ResourceDescription_P <> '' then
            WhseAdditionalCosts_LT."Resource Description" := ResourceDescription_P;
        WhseAdditionalCosts_LT.Validate(Quantity, Quantity_P);
        WhseAdditionalCosts_LT.Validate("Unit Price", UnitPrice_P);
        WhseAdditionalCosts_LT."Source Type" := WhseAdditionalCosts_LT."Source Type"::"From Freight Cost Calculation";
        WhseAdditionalCosts_LT.Insert();
    end;

    local procedure GetDescriptions(LanguageCode_P: Code[10]; TextParameter1_P: Text; TextParameter2_P: Text; GetShipmentperCalcTypes_PQ: Query "BET FN Get Shipment Calc Types"; var Description_P: Text[50])
    var
        Language_LC: Codeunit Language;
        IsHandled: Boolean;
        CostForPackageWeightLbl: Label 'Kosten f. %1 Paket(e) m. Ges.gew. v. %2 kg.', Comment = '%1 %2';
        CostsForPackageShippingUnitEnUsLbl: Label 'Costs f. %1 shipping unit with total weight of %2 m³.', Comment = '%1 %2';
        CostsForPackageShippingUnitLbl: Label 'Kosten f. %1 Versandeinheit Ges.gew. v. %2 kg.', Comment = '%1 %2';
        CostsForPackageVolumeEnUsLbl: Label 'Costs f. %1 pack. with total volum of %2 m³.', Comment = '%1 %2';
        CostsForPackageVolumeLbl: Label 'Kosten f. %1 Paket(e) m. Ges.Vol. v. %2 m³.', Comment = '%1 %2';
        CostsForPackageWeightEnUsLbl: Label 'Costs f. %1 pack. with total weight of %2 kg.', Comment = '%1 %2';
    begin
        IsHandled := false;
        OnBeforeGetDescriptionsProcedure(LanguageCode_P, TextParameter1_P, TextParameter2_P, GetShipmentperCalcTypes_PQ, Description_P, IsHandled);
        if IsHandled then
            exit;

        case Language_LC.GetLanguageIdOrDefault(LanguageCode_P) of
            1031:
                case GetShipmentperCalcTypes_PQ.Type_of_Calculation of
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::Weight:
                        Description_P := CopyStr(StrSubstNo(CostForPackageWeightLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::Volume:
                        Description_P := CopyStr(StrSubstNo(CostsForPackageVolumeLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::"No. of Shipping Units":
                        Description_P := CopyStr(StrSubstNo(CostsForPackageShippingUnitLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                end;
            else
                case GetShipmentperCalcTypes_PQ.Type_of_Calculation of
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::Weight:
                        Description_P := CopyStr(StrSubstNo(CostsForPackageWeightEnUsLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::Volume:
                        Description_P := CopyStr(StrSubstNo(CostsForPackageVolumeEnUsLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                    GetShipmentperCalcTypes_PQ.Type_of_Calculation::"No. of Shipping Units":
                        Description_P := CopyStr(StrSubstNo(CostsForPackageShippingUnitEnUsLbl, TextParameter1_P, TextParameter2_P), 1, MaxStrLen(Description_P));
                end;
        end;
    end;

    procedure IsResourceFreight(Resource_P: Code[20]): Boolean
    var
        Resource_LT: Record Resource;
        ShippingAgent_LT: Record "Shipping Agent";
    begin
        if not Resource_LT.Get(Resource_P) then
            exit(false);

        ShippingAgent_LT.Reset();
        ShippingAgent_LT.SetRange("BET FN Resource No", Resource_LT."No.");
        if ShippingAgent_LT.IsEmpty() then
            exit(false);

        exit(true);
    end;

    procedure ProcessFreightCosts(SalesHeader_PT: Record "Sales Header")
    var
        TempPostWhsShipHeader_LTT: Record "Posted Whse. Shipment Header" temporary;
        WhseFreightCostMgt_LC: Codeunit "BET FN Warehouse Frt Cst Mgt";
    begin
        // Frachtkostenberechnung bei Übernahme der Verkaufslieferzeilen in eine Verkaufsrechnung
        GetPostedWhsShipHeaderInSalesInvoice(SalesHeader_PT, TempPostWhsShipHeader_LTT);
        WhseFreightCostMgt_LC.FreightCostsCalculation(SalesHeader_PT, TempPostWhsShipHeader_LTT);
    end;

    procedure CheckShippingCostSetup(WarehouseShipmentHeader: Record "Warehouse Shipment Header")
    var
        ShipmentMethod: Record "Shipment Method";
        BETFNShippingCost: Record "BET FN Ship. Cost";
        IsHandled: Boolean;
        ShippingCostNotFoundErr: Label 'No record found in %1 for %2 %3, %4 %5 and %6 %7 (%8: %9).', Comment = '%1 = Table Caption, %2 = Field Caption, %3 = Field Value, %4 = Field Caption, %5 = Field Value, %6 = Field Caption, %7 = Field Value %8 = Table Caption, %9 = Field Value';
    begin
        IsHandled := false;
        OnBeforeCheckShippingCostSetup(WarehouseShipmentHeader, IsHandled);
        if IsHandled then
            exit;

        if ShipmentMethod.Get(WarehouseShipmentHeader."Shipment Method Code") then
            if ShipmentMethod."BET FN Calculate Freight" then begin
                //check if manual freight cost exists
                if CheckFreightCostExists(Database::"Warehouse Shipment Header", WarehouseShipmentHeader."No.") then
                    exit;

                WarehouseShipmentHeader.TestField("Shipping Agent Code");
                WarehouseShipmentHeader.TestField("Shipping Agent Service Code");

                //Find record in shipping cost
                BETFNShippingCost.Reset();
                BETFNShippingCost.SetRange("Shipping Agent Code", WarehouseShipmentHeader."Shipping Agent Code");
                BETFNShippingCost.SetRange("Shipping Agent Service Code", WarehouseShipmentHeader."Shipping Agent Service Code");
                BETFNShippingCost.SetRange("Country Code", WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code");
                if BETFNShippingCost.IsEmpty() then
                    Error(ShippingCostNotFoundErr, BETFNShippingCost.TableCaption(),
                                                   BETFNShippingCost.FieldCaption("Shipping Agent Code"), WarehouseShipmentHeader."Shipping Agent Code",
                                                   BETFNShippingCost.FieldCaption("Shipping Agent Service Code"), WarehouseShipmentHeader."Shipping Agent Service Code",
                                                   BETFNShippingCost.FieldCaption("Country Code"), WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code",
                                                   WarehouseShipmentHeader.TableCaption(), WarehouseShipmentHeader."No.");
            end;
    end;

    local procedure GetPostedWhsShipHeaderInSalesInvoice(SalesHeader_PT: Record "Sales Header"; var PostWhsShipHeader_PTT: Record "Posted Whse. Shipment Header" temporary)
    var
        SalesLine_LT: Record "Sales Line";
    begin
        // Ermittelt die unterschiedlichen Geb. Warenausgangsköpfe, die in einer VK-Rechnung enthalten sind. Ersetzt die
        // ehemals direkt in CU64 implementierte Funktionalität auf Basis von temporären Tabellen.
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetFilter("BET FN Posted Whse Shpt No", '<>%1', '');
        if SalesLine_LT.FindSet(true) then
            repeat
                if not PostWhsShipHeader_PTT.Get(SalesLine_LT."BET FN Posted Whse Shpt No") then begin
                    PostWhsShipHeader_PTT.Init();
                    PostWhsShipHeader_PTT."No." := SalesLine_LT."BET FN Posted Whse Shpt No";
                    PostWhsShipHeader_PTT.Insert();
                end;
            until SalesLine_LT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDescriptions(Type_P: Integer; WhseDocument_P: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetDescriptionsProcedure(LanguageCode_P: Code[10]; TextParameter1: Text; TextParameter2: Text; GetShipmentperCalcTypes: Query "BET FN Get Shipment Calc Types"; var Description: Text[50]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeToCalculateFreightCosts(Type_P: Integer; WhseDocument_P: Code[20]; var CalculateFreightCosts: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateQtyInInvInPostedWhseAdditionalCostsChange(var SalesLine: Record "Sales Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePostedWhseAdditionalCosts(WhseShipmentNo: Code[20]; PostedWhseShipmentNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckFreightCostExists(Type: Integer; WhseDocumentNo: Code[20]; var Result: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartCalculateFreightCosts(Type: Integer; WhseDocumentNo: Code[20]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetFreightCosts(GetShipmentperCalcTypes: Query "BET FN Get Shipment Calc Types"; ShippingAgentCode: Code[10]; ShippingAgentServiceCode: Code[10]; CurrencyCode: Code[10]; ShippingUnit: Code[10]; var NoOfPackages: Integer; var TotalWeight: Decimal; var TotalVolume: Decimal; var TotalFreightCost: Decimal; var FindShippingCosts: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcFreightCostsCaseElseTypeOfCalc(GetShipmentperCalcTypes_LQ: Query "BET FN Get Shipment Calc Types"; GetShipmentperShippingUnits_LQ: Query "BET FN Get Shipment Shpg Ut"; Customer_LT: Record Customer; BETFNResourceNo: Code[20]; Description_L: Text[50]; TotalFreightCost_L: Decimal; TotalWeight_L: Decimal; NextLineNo_L: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckShippingCostSetup(WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var IsHandled: Boolean)
    begin
    end;

}

