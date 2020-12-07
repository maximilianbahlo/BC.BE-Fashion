/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
codeunit 5407719 "BET FN Retail Action Mgt"
{
    // beterna FD 05.09.18  Objekt angelegt - übernommen aus JF


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure TestStatusOpen_RA(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        StatusNotOpenErr: Label 'Status must be Open.';
    begin
        if not (RetailActionAssigned_PT.Status = RetailActionAssigned_PT.Status::Open) then
            Error(StatusNotOpenErr);
    end;

    [Scope('OnPrem')]
    procedure TestStatusOpen_CA(var Campaign_PT: Record Campaign)
    var
        StatusNotOpenErr: Label 'Status must be Open.';
    begin
        if not (Campaign_PT."BET FN Status" = Campaign_PT."BET FN Status"::Open) then
            Error(StatusNotOpenErr);
    end;

    [Scope('OnPrem')]
    procedure SetFields(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        Item_LT: Record Item;
        Campaign_LT: Record Campaign;
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
    begin
        RetailActionAssigned_PT."Vendor Item No." := '';
        if Item_LT.Get(RetailActionAssigned_PT."Item No.") then
            RetailActionAssigned_PT."Vendor Item No." := Item_LT."Vendor Item No.";

        if Campaign_LT.Get(RetailActionAssigned_PT.Action) then begin
            RetailActionAssigned_PT.Description := Campaign_LT.Description;
            RetailActionAssigned_PT."Action Reduction %" := Campaign_LT."BET FN Action Reduction Pctg";
            RetailActionAssigned_PT."Rounded Prices" := Campaign_LT."BET FN Rounded Prices";
            RetailActionAssigned_PT."Campaign Starting Date" := Campaign_LT."Starting Date";
            RetailActionAssigned_PT."Campaign Ending Date" := Campaign_LT."Ending Date";
        end;

        if RetailActionAssigned_LT.Get(RetailActionAssigned_PT."Item No.", RetailActionAssigned_PT.Action,
                                       RetailActionAssigned_PT."Colour Code") then
            RetailActionAssigned_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure UpdateOrderNo(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        PurchLine_LT: Record "Purchase Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
    begin
        FashionSetup_LT.Get();

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "Variant Code",
                                   "Drop Shipment", "Location Code", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", RetailActionAssigned_PT."Item No.");
        if RetailActionAssigned_PT."Colour Code" <> '' then
            PurchLine_LT.SetRange("BET FN Colour", RetailActionAssigned_PT."Colour Code");
        PurchLine_LT.SetRange("Location Code", FashionSetup_LT."Central Warehouse Retail");
        if PurchLine_LT.FindFirst() then
            RetailActionAssigned_PT.Validate(RetailActionAssigned_PT."Order No.", PurchLine_LT."Document No.");

    end;

    [Scope('OnPrem')]
    procedure UpdatePrices(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        Campaign_LT: Record Campaign;
        Item_LT: Record Item;
        ItemCostMgt_LC: Codeunit ItemCostManagement;
        AverageCostLCY_L: Decimal;
        AverageCostACY_L: Decimal;
    begin
        TestStatusOpen_RA(RetailActionAssigned_PT);

        Campaign_LT.Get(RetailActionAssigned_PT.Action);
        Item_LT.Get(RetailActionAssigned_PT."Item No.");

        ItemCostMgt_LC.CalculateAverageCost(Item_LT, AverageCostLCY_L, AverageCostACY_L);
        RetailActionAssigned_PT."Unit Cost" := AverageCostLCY_L;

        RetailActionAssigned_PT."Unit Price" := GetSalesPrice(RetailActionAssigned_PT);
        RetailActionAssigned_PT."Campaign Unit Price" := RetailActionAssigned_PT."Unit Price";
        RetailActionAssigned_PT."Campaign Unit Price" := RetailActionAssigned_PT."Campaign Unit Price" - (RetailActionAssigned_PT."Campaign Unit Price" * RetailActionAssigned_PT."Action Reduction %" / 100);
        if RetailActionAssigned_PT."Rounded Prices" then
            GetRoundedPrice(RetailActionAssigned_PT);

        CalculateProfit(RetailActionAssigned_PT);

    end;

    [Scope('OnPrem')]
    procedure GetSalesPrice(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned"): Decimal
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        Date_L: Date;
    begin
        if RetailActionAssigned_PT."Item No." = '' then
            exit;

        FashionSetup_LT.Get();
        FashionSetup_LT.TestField("Retail Price Group");
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", RetailActionAssigned_PT."Item No.");
        if ItemVariant_LT.FindFirst() then begin
            if RetailActionAssigned_PT."Campaign Starting Date" <> 0D then
                Date_L := RetailActionAssigned_PT."Campaign Starting Date";

            Clear(SalesPriceCalcFunctions_LC);
            SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                  '',
                                                  ItemVariant_LT."Item No.",
                                                  ItemVariant_LT,
                                                  '',
                                                  '',
                                                  FashionSetup_LT."Retail Price Group",
                                                  Date_L);
            exit(TempSalesLine_LTT."Unit Price");
        end;
    end;

    [Scope('OnPrem')]
    procedure CalculateProfit(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    begin
        if RetailActionAssigned_PT."Campaign Unit Price" = 0 then
            RetailActionAssigned_PT."Action Profit %" := 0
        else
            RetailActionAssigned_PT."Action Profit %" :=
              Round((RetailActionAssigned_PT."Campaign Unit Price" - RetailActionAssigned_PT."Unit Cost") / RetailActionAssigned_PT."Campaign Unit Price" * 100, 0.1);

        if RetailActionAssigned_PT."Unit Price" = 0 then
            RetailActionAssigned_PT."Gross Sales Profit %" := 0
        else
            RetailActionAssigned_PT."Gross Sales Profit %" :=
              Round((RetailActionAssigned_PT."Unit Price" - RetailActionAssigned_PT."Unit Cost") / RetailActionAssigned_PT."Unit Price" * 100, 0.1);

        if (RetailActionAssigned_PT."Unit Price" <> 0) then
            RetailActionAssigned_PT."Action Reduction %" := 100 - (RetailActionAssigned_PT."Campaign Unit Price" * 100 / RetailActionAssigned_PT."Unit Price");

    end;

    [Scope('OnPrem')]
    procedure GetRoundedPrice(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        RoundedPriceHeader_LT: Record "BET FN Rounded Prices Header";
        RoundedPriceLine_LT: Record "BET FN Rounded Prices Line";
    begin
        RoundedPriceHeader_LT.Reset();
        RoundedPriceHeader_LT.SetFilter(Date, '%1|<=%2', 0D, RetailActionAssigned_PT."Campaign Starting Date");
        RoundedPriceHeader_LT.SetFilter("Currency Code", '%1|%2', '', RetailActionAssigned_PT."Currency Code");
        if RoundedPriceHeader_LT.FindLast() then begin
            RoundedPriceLine_LT.Reset();
            RoundedPriceLine_LT.SetRange("Rounded Price Code", RoundedPriceHeader_LT.Code);
            RoundedPriceLine_LT.SetFilter("Price To", '>=%1', RetailActionAssigned_PT."Campaign Unit Price");
            if RoundedPriceLine_LT.FindFirst() then
                RetailActionAssigned_PT."Campaign Unit Price" := RoundedPriceLine_LT."Price On Label";
        end;

    end;

    [Scope('OnPrem')]
    procedure CalcExpectedReceiptDate(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        OrderProcLine_LT: Record "BET FN Model Procedure Line";
        PurchLine_LT: Record "Purchase Line";
        PurchHeader_LT: Record "Purchase Header";
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
    begin
        if RetailActionAssigned_PT."Order No." <> '' then begin
            OrderProcLine_LT.Reset();
            OrderProcLine_LT.SetCurrentKey("Document No.", "Table ID", "Field ID", "Document Type");
            OrderProcLine_LT.SetRange("Document Type", OrderProcLine_LT."Document Type"::Order);
            OrderProcLine_LT.SetRange("Document No.", RetailActionAssigned_PT."Order No.");
            OrderProcLine_LT.SetRange("Item No.", RetailActionAssigned_PT."Item No.");
            OrderProcLine_LT.SetRange("Table ID", 38);
            OrderProcLine_LT.SetRange("Field ID", PurchHeader_LT.FieldNo("Expected Receipt Date"));
            if OrderProcLine_LT.FindFirst() then
                RetailActionAssigned_PT."Expected Receipt Date" := OrderProcLine_LT."Due Date"
            else begin
                PurchLine_LT.Reset();
                PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
                PurchLine_LT.SetRange("Document No.", RetailActionAssigned_PT."Order No.");
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetRange("No.", RetailActionAssigned_PT."Item No.");
                if PurchLine_LT.FindFirst() then
                    RetailActionAssigned_PT."Expected Receipt Date" := PurchLine_LT."Expected Receipt Date";
            end;
        end;
        if RetailActionAssigned_LT.Get(RetailActionAssigned_PT."Item No.", RetailActionAssigned_PT.Action,
                                       RetailActionAssigned_PT."Colour Code") then
            RetailActionAssigned_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure UpdateReduction(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    begin
        if RetailActionAssigned_PT."Unit Price" <> 0 then
            RetailActionAssigned_PT.Reduction :=
            (RetailActionAssigned_PT."Campaign Unit Price" / RetailActionAssigned_PT."Unit Price" - 1) * 100;
    end;

    [Scope('OnPrem')]
    procedure UpdateUnitPrice(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        FashionSetup_LT.Get();
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", RetailActionAssigned_PT."Item No.");
        if RetailActionAssigned_PT."Colour Code" <> '' then
            ItemVariant_LT.SetRange("BET FN Colour", RetailActionAssigned_PT."Colour Code");
        if ItemVariant_LT.FindFirst() then begin
            SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                  '',
                                                  RetailActionAssigned_PT."Item No.",
                                                  ItemVariant_LT,
                                                  '',
                                                  '',
                                                  FashionSetup_LT."Retail Price Group",
                                                  WorkDate());
            RetailActionAssigned_PT."Unit Price" := TempSalesLine_LTT."Unit Price";
            if RetailActionAssigned_PT."Campaign Unit Price" = 0 then
                RetailActionAssigned_PT."Campaign Unit Price" := RetailActionAssigned_PT."Unit Price";
        end;

        if RetailActionAssigned_PT."Unit Price" <> 0 then
            RetailActionAssigned_PT.Reduction :=
            (RetailActionAssigned_PT."Campaign Unit Price" / RetailActionAssigned_PT."Unit Price" - 1) * 100;
    end;

    [Scope('OnPrem')]
    procedure TestItemInAnotherAction(var RetailActionAssigned_PT: Record "BET FN Retail Action Assigned")
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
        ItemAlreadyInCampaignMsg: Label 'Item %1 is already in Campaign %2.', Comment = '%1 %2';
    begin
        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetRange("Item No.", RetailActionAssigned_PT."Item No.");
        RetailActionAssigned_LT.SetFilter(Action, '<>%1', RetailActionAssigned_PT.Action);
        RetailActionAssigned_LT.SetFilter("Campaign Starting Date", '<=%1', WorkDate());
        RetailActionAssigned_LT.SetFilter("Campaign Ending Date", '>=%1', WorkDate());
        if not RetailActionAssigned_LT.IsEmpty() then begin
            RetailActionAssigned_LT.FindFirst();
            Message(ItemAlreadyInCampaignMsg, RetailActionAssigned_PT."Item No.", RetailActionAssigned_LT.Action);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetRetailActionFromPurchOrder(PurchOrderNo_P: Code[20]; var CampaignNo_P: Code[20]; var CampaignText_P: Text)
    var
        PurchHeader_LT: Record "Purchase Header";
        PurchaseLine_LT: Record "Purchase Line";
        Item_LT: Record Item;
        ItemNo_L: Code[20];
    begin
        if not PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchOrderNo_P) then
            exit;

        CampaignText_P := '';

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        if PurchaseLine_LT.FindFirst() then
            ItemNo_L := PurchaseLine_LT."No.";

        if Item_LT.Get(ItemNo_L) then
            GetRetailActionFromItem(Item_LT."No.", '', PurchHeader_LT."Expected Receipt Date", CampaignNo_P, CampaignText_P);
    end;

    [Scope('OnPrem')]
    procedure GetRetailActionFromPurchOrderLine(PurchOrderNo_P: Code[20]; ItemNo_P: Code[20]; Colour_P: Code[10]; var CampaignNo_P: Code[20]; var CampaignText_P: Text)
    var
        PurchHeader_LT: Record "Purchase Header";
        Item_LT: Record Item;
    begin
        if not PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchOrderNo_P) then
            exit;

        CampaignText_P := '';

        if Item_LT.Get(ItemNo_P) then
            GetRetailActionFromItem(Item_LT."No.", Colour_P, PurchHeader_LT."Expected Receipt Date", CampaignNo_P, CampaignText_P);
    end;

    [Scope('OnPrem')]
    procedure GetRetailActionFromItem(ItemNo_P: Code[20]; Colour_P: Code[10]; Date_P: Date; var CampaignNo_P: Code[20]; var CampaignText_P: Text): Boolean
    var
        TempCampaign_LTT: Record Campaign temporary;
        Campaign_LT: Record Campaign;
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
    begin
        CampaignNo_P := '';
        CampaignText_P := '';

        TempCampaign_LTT.Reset();
        TempCampaign_LTT.DeleteAll();

        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetCurrentKey("Item No.", "Campaign Starting Date");
        RetailActionAssigned_LT.SetRange("Item No.", ItemNo_P);
        if Colour_P <> '' then
            RetailActionAssigned_LT.SetFilter("Colour Code", '%1|%2', Colour_P, '');
        RetailActionAssigned_LT.SetFilter("Campaign Ending Date", '>=%1', Date_P);
        RetailActionAssigned_LT.SetRange(Canceled, false);
        if RetailActionAssigned_LT.FindSet(false, false) then begin
            repeat
                if not TempCampaign_LTT.Get(RetailActionAssigned_LT.Action) and Campaign_LT.Get(RetailActionAssigned_LT.Action) then begin
                    TempCampaign_LTT.Init();
                    TempCampaign_LTT.TransferFields(Campaign_LT);

                    if TempCampaign_LTT.Description = '' then
                        TempCampaign_LTT.Description := Format(TempCampaign_LTT."BET FN Action Type");

                    TempCampaign_LTT.Insert();
                end;
            until RetailActionAssigned_LT.Next() = 0;

            TempCampaign_LTT.Reset();
            if TempCampaign_LTT.FindSet(false, false) then
                repeat
                    if CampaignText_P = '' then
                        CampaignText_P := TempCampaign_LTT.Description
                    else
                        CampaignText_P := CampaignText_P + ' / ' + TempCampaign_LTT.Description;
                until TempCampaign_LTT.Next() = 0;

            if TempCampaign_LTT.Find('-') and (TempCampaign_LTT.Next() = 0) then
                CampaignNo_P := TempCampaign_LTT."No.";
        end;

        exit(not TempCampaign_LTT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure UpdateRetailActionLinesFromCampaign(var Campaign_PT: Record Campaign; FieldCaption_P: Text[30])
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
    begin
        if Campaign_PT.IsTemporary() then
            exit;

        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetRange(Action, Campaign_PT."No.");
        if RetailActionAssigned_LT.FindSet(true, false) then
            repeat
                case FieldCaption_P of
                    Campaign_PT.FieldCaption(Campaign_PT."BET FN Action Reduction Pctg"):
                        begin
                            RetailActionAssigned_LT."Action Reduction %" := Campaign_PT."BET FN Action Reduction Pctg";
                            UpdatePrices(RetailActionAssigned_LT);
                            RetailActionAssigned_LT.Modify();
                        end;
                    Campaign_PT.FieldCaption(Campaign_PT."Starting Date"):
                        begin
                            RetailActionAssigned_LT."Campaign Starting Date" := Campaign_PT."Starting Date";
                            UpdatePrices(RetailActionAssigned_LT);
                            RetailActionAssigned_LT.Modify();
                        end;
                    Campaign_PT.FieldCaption(Campaign_PT."Ending Date"):
                        begin
                            RetailActionAssigned_LT."Campaign Ending Date" := Campaign_PT."Ending Date";
                            RetailActionAssigned_LT.Modify();
                        end;
                    Campaign_PT.FieldCaption(Campaign_PT."BET FN Rounded Prices"):
                        begin
                            RetailActionAssigned_LT."Rounded Prices" := Campaign_PT."BET FN Rounded Prices";
                            if not Campaign_PT."BET FN Rounded Prices" then
                                RetailActionAssigned_LT."Action Reduction %" := Campaign_PT."BET FN Action Reduction Pctg";
                            UpdatePrices(RetailActionAssigned_LT);
                            RetailActionAssigned_LT.Modify();
                        end;
                end;
            until RetailActionAssigned_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure UpdateCampaignLocSchedFromCampaign(var Campaign_PT: Record Campaign; FieldCaption_P: Text[30])
    var
        CampaignLocationSchedule_LT: Record "BET FN Campaign Location Sched";
    begin
        if Campaign_PT.IsTemporary() then
            exit;

        CampaignLocationSchedule_LT.Reset();
        CampaignLocationSchedule_LT.SetRange("Campaign No.", Campaign_PT."No.");
        if CampaignLocationSchedule_LT.FindSet(true, false) then
            repeat
                case FieldCaption_P of
                    Campaign_PT.FieldCaption(Campaign_PT."Starting Date"):
                        begin
                            CampaignLocationSchedule_LT."Starting Date" := Campaign_PT."Starting Date";
                            CampaignLocationSchedule_LT.Modify();
                        end;
                    Campaign_PT.FieldCaption(Campaign_PT."Ending Date"):
                        begin
                            CampaignLocationSchedule_LT."Ending Date" := Campaign_PT."Ending Date";
                            CampaignLocationSchedule_LT.Modify();
                        end;
                end;
            until CampaignLocationSchedule_LT.Next() = 0;

    end;

    [Scope('OnPrem')]
    procedure SetCampaignStatus(var Campaign_PT: Record Campaign; Status_P: Option Open,Release,Finished)
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
        CampLocationSchedule_LT: Record "BET FN Campaign Location Sched";
        ItemHasNoCampaignSalesPriceErr: Label 'Item %1 has no Campaign Sales Price', Comment = '%1';
        NothingToReleaseErr: Label 'Nothing to release.';
        DocumentIsFinishedErr: Label 'The document is finished.';
        DocumentIsNotReleasedErr: Label 'The document isn''t released.';
    begin
        if Campaign_PT."BET FN Status" = Campaign_PT."BET FN Status"::Finished then
            Error(DocumentIsFinishedErr);

        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetCurrentKey(Action);
        RetailActionAssigned_LT.SetRange(Action, Campaign_PT."No.");
        if RetailActionAssigned_LT.IsEmpty() then
            Error(NothingToReleaseErr);

        if Status_P = Status_P::Release then begin
            RetailActionAssigned_LT.SetFilter("Campaign Unit Price", '=%1', 0);
            if RetailActionAssigned_LT.FindFirst() then
                Error(ItemHasNoCampaignSalesPriceErr, RetailActionAssigned_LT."Item No.");
        end;

        case Status_P of
            Status_P::Open:
                begin
                    if Campaign_PT."BET FN Status" = Campaign_PT."BET FN Status"::Open then
                        exit;
                    Campaign_PT."BET FN Status" := Campaign_PT."BET FN Status"::Open;
                end;
            Status_P::Release:
                begin
                    if Campaign_PT."BET FN Status" = Campaign_PT."BET FN Status"::Released then
                        exit;

                    Campaign_PT."BET FN Status" := Campaign_PT."BET FN Status"::Released;
                end;
            Status_P::Finished:
                begin
                    if Campaign_PT."BET FN Status" <> Campaign_PT."BET FN Status"::Released then
                        Error(DocumentIsNotReleasedErr);
                    Campaign_PT."BET FN Status" := Campaign_PT."BET FN Status"::Finished;
                end;
            else
                exit;
        end;

        Campaign_PT.Modify();

        //Aktualisiert zugeordnete Zeilen
        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetCurrentKey(Action);
        RetailActionAssigned_LT.SetRange(Action, Campaign_PT."No.");
        RetailActionAssigned_LT.ModifyAll(Status, Campaign_PT."BET FN Status", true);

        CampLocationSchedule_LT.Reset();
        CampLocationSchedule_LT.SetRange("Campaign No.", Campaign_PT."No.");
        CampLocationSchedule_LT.ModifyAll(Status, Campaign_PT."BET FN Status", true);
    end;

    [Scope('OnPrem')]
    procedure AssignItemToCampaign(Campaign_PT: Record Campaign; ItemNo_P: Code[20])
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
        Item_LT: Record Item;
        ItemAlreadyAssignedErr: Label 'Item %1 is already assigned to campaign %2.', Comment = '%1 %2';
        ItemHasBeenAssignedMsg: Label 'Item %1 has been assigned to campaign %2.', Comment = '%1 %2';
    begin
        Item_LT.Get(ItemNo_P);

        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetRange("Item No.", Item_LT."No.");
        RetailActionAssigned_LT.SetRange(Action, Campaign_PT."No.");
        if not RetailActionAssigned_LT.FindFirst() then begin
            RetailActionAssigned_LT.Init();
            RetailActionAssigned_LT.Validate("Item No.", Item_LT."No.");
            RetailActionAssigned_LT.Validate(Action, Campaign_PT."No.");
            RetailActionAssigned_LT.Insert(true);

            Message(ItemHasBeenAssignedMsg, Item_LT."No.", Campaign_PT."No.");
        end else
            Message(ItemAlreadyAssignedErr, Item_LT."No.", Campaign_PT."No.");
    end;

    [Scope('OnPrem')]
    procedure DeleteRetailActionFromCampaign(var Campaign_PT: Record Campaign)
    var
        RetailActionAssigned_LT: Record "BET FN Retail Action Assigned";
        CampLocationSchedule_LT: Record "BET FN Campaign Location Sched";
    begin
        if Campaign_PT.IsTemporary() then
            exit;

        RetailActionAssigned_LT.Reset();
        RetailActionAssigned_LT.SetCurrentKey(Action);
        RetailActionAssigned_LT.SetRange(Action, Campaign_PT."No.");
        if not RetailActionAssigned_LT.IsEmpty() then
            RetailActionAssigned_LT.DeleteAll();

        CampLocationSchedule_LT.Reset();
        CampLocationSchedule_LT.SetRange("Campaign No.", Campaign_PT."No.");
        if not CampLocationSchedule_LT.IsEmpty() then
            CampLocationSchedule_LT.DeleteAll(true);

    end;
}

