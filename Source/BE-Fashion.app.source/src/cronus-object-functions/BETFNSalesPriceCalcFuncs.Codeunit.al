/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138715 "BET FN Sales Price Calc Funcs"
{
    // beterna SKe 31.07.2019 - erstellt.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure GetSalesPrice_FN(var SalesLine_PT: Record "Sales Line"; CustomerCode_P: Code[20]; ItemNo_P: Code[20]; ItemVariant_PT: Record "Item Variant"; CurrencyCode_P: Code[10]; Season_P: Code[10]; PriceGroup_P: Code[10]; Date_P: Date)
    var
        ColAss_LT: Record "BET FN Colours Assigned";
        CustomerPriceGroup_LT: Record "Customer Price Group";
        Customer_LT: Record Customer;
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 31.07.2019
        // Ermittelung des aktuellen Verkaufspreises für übergebene Parameter.
        // Aus COD7000 "Sales Price Calc. Mgt."
        Clear(SalesLine_PT);
        SalesLine_PT.Reset();

        SalesLine_PT."Sell-to Customer No." := CustomerCode_P;
        SalesLine_PT."Customer Price Group" := PriceGroup_P;
        SalesLine_PT.Type := SalesLine_PT.Type::Item;
        SalesLine_PT."No." := ItemNo_P;
        SalesLine_PT."Variant Code" := ItemVariant_PT.Code;
        SalesLine_PT."BET FN Size Run" := ItemVariant_PT."BET FN Size Run";
        SalesLine_PT."BET FN Size" := ItemVariant_PT."BET FN Size";
        SalesLine_PT."BET FN Colour" := ItemVariant_PT."BET FN Colour";
        SalesLine_PT."BET FN Order Season" := Season_P;

        ColAss_LT.Reset();
        if ItemVariant_PT."Item No." <> '' then
            if ColAss_LT.Get(ItemVariant_PT."Item No.", ItemVariant_PT."BET FN Colour") then
                SalesLine_PT."BET FN Statistic Colour Code" := ColAss_LT."Statistic Colour Code";  // BEDAV USC 16.10.15

        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT."No." := '0'; // skip no. series finding fn ticket #447.
        TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;

        TempSalesHeader_LTT."Posting Date" := Date_P;
        TempSalesHeader_LTT."Shipment Date" := Date_P;
        TempSalesHeader_LTT."Order Date" := Date_P;
        TempSalesHeader_LTT."Document Date" := Date_P;

        //BEDAV TK 07.08.2015 Ticket 28
        if (CustomerCode_P <> '') and
           (Customer_LT.Get(CustomerCode_P)) then begin
            TempSalesHeader_LTT."Prices Including VAT" := Customer_LT."Prices Including VAT";
            SalesLine_PT."VAT Bus. Posting Group" := Customer_LT."VAT Bus. Posting Group";
        end else
            //ENDE
            if PriceGroup_P <> '' then begin
                CustomerPriceGroup_LT.Get(PriceGroup_P);
                TempSalesHeader_LTT."Prices Including VAT" := CustomerPriceGroup_LT."Price Includes VAT";
                SalesLine_PT."VAT Bus. Posting Group" := CustomerPriceGroup_LT."VAT Bus. Posting Gr. (Price)";
            end;

        if CustomerCode_P <> '' then
            TempSalesHeader_LTT.Validate("Sell-to Customer No.", CustomerCode_P);

        TempSalesHeader_LTT.Validate("Currency Code", CurrencyCode_P);

        SalesPriceCalcMgt_LC.FindSalesLinePrice(TempSalesHeader_LTT, SalesLine_PT, 0);
    end;

    [Scope('OnPrem')]
    procedure GetGrossSalesPriceForLocation_FN(SourceType_P: Enum "Sales Line Type"; SourceNo_P: Code[20]; ItemVariant_P: Code[10]; LocationCode_P: Code[10]; StartDate_P: Date): Decimal
    var
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        CustomerPriceGroup_LT: Record "Customer Price Group";
        SalesLine_LT: Record "Sales Line";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
    begin
        // beterna SKe 31.07.2019
        // Brutto VK-Preis (MW) Ermittlung für übergebene Parameter.
        // Aus COD7000 "Sales Price Calc. Mgt."
        if not (SourceType_P in [SourceType_P::Item]) then
            exit;

        if SourceNo_P = '' then
            exit;

        if StartDate_P = 0D then
            StartDate_P := WorkDate();


        case SourceType_P of
            SourceType_P::Item:
                begin
                    if ItemVariant_P = '' then begin
                        ItemVariant_LT.Reset();
                        ItemVariant_LT.SetRange("Item No.", SourceNo_P);
                        if not ItemVariant_LT.IsEmpty() then  // --> KEIN Standardartikel
                            exit;
                    end;

                    if not ItemVariant_LT.Get(SourceNo_P, ItemVariant_P) then
                        Clear(ItemVariant_LT);

                    if not Location_LT.Get(LocationCode_P) then
                        Clear(Location_LT);

                    if not CustomerPriceGroup_LT.Get(Location_LT."BET FN Location Price Group") then
                        Clear(CustomerPriceGroup_LT);

                    // Es dürfen nur Preisgruppen mit der Währung "leer" verwendet werden, wegen der Brutto VK-Preis (MW) Ermittlung in EK-Beleg
                    CustomerPriceGroup_LT.TestField("BET FN Currency Code", '');

                    Clear(SalesLine_LT);

                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LT, '', SourceNo_P, ItemVariant_LT, CustomerPriceGroup_LT."BET FN Currency Code", '', CustomerPriceGroup_LT.Code, StartDate_P);

                    exit(SalesLine_LT."Unit Price");
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SetSuggestedRetailPrice(var SalesLine: Record "Sales Line"; var SalesPrice: Record "Sales Price"; CalledByFieldNo: Integer)
    begin
        // beterna SKe 05.08.2019
        // "Suggested Retail Price" auf Sales Line füllen
        if SalesLine.Type = SalesLine.Type::Item then
            if (SalesLine."BET FN Suggested Retail Price" <> 0) or
            not ((CalledByFieldNo = SalesLine.FieldNo(SalesLine.Quantity)) or
                (CalledByFieldNo = SalesLine.FieldNo(SalesLine."Variant Code")))
            then
                SalesLine."BET FN Suggested Retail Price" := SalesPrice."BET FN Suggested Retail Price";
    end;

    [Scope('OnPrem')]
    procedure FindSalesPriceWithShipmentDate(var SalesLine_PT: Record "Sales Line"; var SalesHeader_PT: Record "Sales Header"; var TempSalesPrice_PT: Record "Sales Price" temporary; Currency_P: Record Currency; CurrencyFactor_P: Decimal; StartingDate_P: Date; Qty_P: Decimal; QtyPerUOM_P: Decimal; ShowAll_P: Boolean; var InHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // Preisfindung im Verkaufsauftrag anhand des Warenausgangsdatums
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then begin
            SalesPriceCalcMgt_LC.FindSalesPrice(
                    TempSalesPrice_PT, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Bill-to Contact No.",
                    SalesLine_PT."Customer Price Group", '', SalesLine_PT."No.", SalesLine_PT."Variant Code", SalesLine_PT."Unit of Measure Code",
                    SalesHeader_PT."Currency Code", SalesLine_PT."Shipment Date", ShowAll_P);
            InHandled_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure FindSalesLineDiscWithShipmentDate(var SalesLine_PT: Record "Sales Line"; var SalesHeader_PT: Record "Sales Header"; var TempSalesLineDisc_PT: Record "Sales Line Discount" temporary; StartingDate_P: Date; Qty_P: Decimal; QtyPerUOM_P: Decimal; ShowAll_P: Boolean; var IsHandled_P: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item_LT: Record Item;
        SalesPriceCalcMgt_LC: Codeunit "Sales Price Calc. Mgt.";
    begin
        // beterna SKe 07.08.2019
        // Zeilenrabattfindung im Verkaufsauftrag anhand des Warenausgangsdatums
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then begin
            Item_LT.Get(SalesLine_PT."No.");
            SalesPriceCalcMgt_LC.FindSalesLineDisc(
              TempSalesLineDisc_PT, SalesHeader_PT."Sell-to Customer No.", SalesHeader_PT."Bill-to Contact No.",
              SalesLine_PT."Customer Disc. Group", '', SalesLine_PT."No.", Item_LT."Item Disc. Group", SalesLine_PT."Variant Code", SalesLine_PT."Unit of Measure Code",
              SalesHeader_PT."Currency Code", SalesLine_PT."Shipment Date", ShowAll_P);

            IsHandled_P := true;
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfDiscountIsValidForShipmentDate(var SalesLine_PT: Record "Sales Line"; var SalesLineDiscount_PT: Record "Sales Line Discount")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsLessThanErr: Label '%1 is less than %2 in the %3.', Comment = '%1, %2, %3';
    begin
        // beterna SKe 07.08.2019
        // Rabattauswahl im Verkaufsauftrag anhand des Warenausgangsdatums
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then
            if SalesLineDiscount_PT."Starting Date" > SalesLine_PT."Shipment Date" then
                Error(
                  IsLessThanErr,
                  SalesLine_PT.FieldCaption("Shipment Date"),
                  SalesLineDiscount_PT.FieldCaption("Starting Date"),
                  SalesLineDiscount_PT.TableCaption());
    end;

    [Scope('OnPrem')]
    procedure CheckIfPriceIsValidForShipmentDate(var SalesHeader_PT: Record "Sales Header"; var SalesLine_PT: Record "Sales Line"; var TempSalesPrice_PT: Record "Sales Price" temporary)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        IsLessThanErr: Label '%1 is less than %2 in the %3.', Comment = '%1, %2, %3';
    begin
        // beterna SKe 07.08.2019
        // Preisauswahl im Verkaufsauftrag anhand des Warenausgangsdatums
        FashionSetup_LT.Get();
        if FashionSetup_LT."Sales Price per Shipment Date" then
            if TempSalesPrice_PT."Starting Date" > SalesLine_PT."Shipment Date" then
                Error(
                  IsLessThanErr,
                  SalesLine_PT.FieldCaption("Shipment Date"),
                  TempSalesPrice_PT.FieldCaption("Starting Date"),
                  TempSalesPrice_PT.TableCaption());
    end;

    procedure FindItemJnlLinePrice_FN(var ItemJournalLine: Record "Item Journal Line"; CalledByFieldNo: Integer; var IsHandled: Boolean)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Item: Record "Item";
        TempSalesPrice: Record "Sales Price" temporary;
        SalesPriceCalcMgt: Codeunit "Sales Price Calc. Mgt.";
        FoundSalesPrice: Boolean;
    begin
        IsHandled := true;
        SalesPriceCalcMgt.SetCurrency('', 0, 0D);
        SalesPriceCalcMgt.SetVAT(false, 0, 0, '');
        SalesPriceCalcMgt.SetUoM(Abs(ItemJournalLine.Quantity), ItemJournalLine."Qty. per Unit of Measure");
        ItemJournalLine.TestField(ItemJournalLine."Qty. per Unit of Measure");
        Item.Get(ItemJournalLine."Item No.");
        SalesPriceCalcMgt.SetItem(Item."No.");

        FashionSetup_LT.Get();
        if FashionSetup_LT."Retail Price Group" <> '' then
            SalesPriceCalcMgt.FindSalesPrice(TempSalesPrice, '', '', FashionSetup_LT."Retail Price Group", '',
                           ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code", '', ItemJournalLine."Posting Date", false)
        else
            SalesPriceCalcMgt.FindSalesPrice(TempSalesPrice, '', '', '', '',
                           ItemJournalLine."Item No.", ItemJournalLine."Variant Code", ItemJournalLine."Unit of Measure Code", '', ItemJournalLine."Posting Date", false);

        SalesPriceCalcMgt.CalcBestUnitPrice(TempSalesPrice);
        if FoundSalesPrice or
           not ((CalledByFieldNo = ItemJournalLine.FieldNo(ItemJournalLine.Quantity)) or
                (CalledByFieldNo = ItemJournalLine.FieldNo(ItemJournalLine."Variant Code")))
        then begin
            if ItemJournalLine."Entry Type" = ItemJournalLine."Entry Type"::Sale then
                // Fashion Preis bei Verkauf übergeben
                ItemJournalLine.Validate(ItemJournalLine."Unit Amount", TempSalesPrice."Unit Price");

            if TempSalesPrice."Price Includes VAT" and
               (TempSalesPrice."Currency Code" = '') then begin
                ItemJournalLine.Validate(ItemJournalLine."BET FN Gross Sales Price LCY", TempSalesPrice."BET FN Origin Price Incl VAT");
                ItemJournalLine.Validate(ItemJournalLine."BET FN Real Gs Sales Pr LCY", TempSalesPrice."BET FN Origin Price Incl VAT");
            end;
        end;

    end;
}

