/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
codeunit 5407548 "BET FN WS Daily Sales Pr Mgt"
{
    // Fashion [be-commerce]
    // BEDAV SF 16.02.16 inkl. mwst


    trigger OnRun()
    begin
        CalculateBatch();
    end;

    procedure CalculateBatch()
    var
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        CalculateSalesPriceLbl: Label 'Calculate Sales Price for E-Commerce';
    begin
        Item_LT.Reset();
        Item_LT.SetRange("BET FN WS Item", true);
        if Item_LT.FindSet() then begin
            Clear(DialogMgt_LC);
            DialogMgt_LC.OpenDialog(Item_LT.Count(), CalculateSalesPriceLbl);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                CalculateSingleItem(Item_LT);
            until Item_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CalculateSingleItem(Item_PT: Record Item)
    var
        TempWebshopDailySalesPrice_LTT: Record "BET FN WS Daily Sales Price" temporary;
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        TempWebshopChannel_LTT: Record "BET FN WS Channel" temporary;
        WebshopMgt_LC: Codeunit "BET FN WS Mgt";
        PriceChanged_L: Boolean;
    begin

        if not Item_PT."BET FN WS Item" then
            exit;

        TempWebshopDailySalesPrice_LTT.Reset();
        TempWebshopDailySalesPrice_LTT.DeleteAll();

        TempWebshopChannel_LTT.Reset();
        TempWebshopChannel_LTT.DeleteAll();

        Clear(PriceChanged_L);

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
        WebshopItemSelection_LT.SetRange("Source Code 1", Item_PT."No.");
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if WebshopItemSelection_LT.FindSet() then
            repeat
                if CalcItemVariantSelection(WebshopItemSelection_LT) then
                    if not TempWebshopChannel_LTT.Get(WebshopItemSelection_LT."Webshop Channel Code") then begin
                        TempWebshopChannel_LTT.Init();
                        TempWebshopChannel_LTT.Code := WebshopItemSelection_LT."Webshop Channel Code";
                        TempWebshopChannel_LTT.Insert();
                    end;
            until (WebshopItemSelection_LT.Next() = 0);

        // Update pro Channel auslösen
        TempWebshopChannel_LTT.Reset();
        if TempWebshopChannel_LTT.FindSet() then
            repeat
                Clear(WebshopMgt_LC);
                WebshopMgt_LC.SetUpdatePrice(Item_PT."No.", TempWebshopChannel_LTT.Code);
            until TempWebshopChannel_LTT.Next() = 0;
    end;

    procedure CalcItemVariantSelection(WebshopItemSelection_PT: Record "BET FN WS Item Selection"): Boolean
    var
        WebshopItemSelection_LT: Record "BET FN WS Item Selection";
        WebshopPropertiesAssigned_LT: Record "BET FN WS Properties Assigned";
        WebshopDailySalesPrice_LT: Record "BET FN WS Daily Sales Price";
        TempWebshopDailySalesPrice_LTT: Record "BET FN WS Daily Sales Price" temporary;
        CustomerPriceGroup_LT: Record "Customer Price Group";
        ItemVariant_LT: Record "Item Variant";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        UpdatePrize_L: Boolean;
    begin
        WebshopItemSelection_LT.Get(WebshopItemSelection_PT."Webshop Channel Code",
                                    WebshopItemSelection_PT."Source Type",
                                    WebshopItemSelection_PT."Source Code 1",
                                    WebshopItemSelection_PT."Source Code 2",
                                    WebshopItemSelection_PT."Source Code 3");

        TempWebshopDailySalesPrice_LTT.Reset();
        TempWebshopDailySalesPrice_LTT.DeleteAll();

        Clear(UpdatePrize_L);

        // Preisgruppen werden nun an den Ländern pro Webshopkanal eingerichtet
        WebshopPropertiesAssigned_LT.Reset();
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"BET FN WS Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelection_LT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Country/Region");
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        WebshopPropertiesAssigned_LT.SetFilter("Customer Price Group", '<>%1', '');

        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat
                //Preise pro Variante Preisgruppe merken (da die öfters vorkommen kann)
                if not TempWebshopDailySalesPrice_LTT.Get('',
                                                       WebshopItemSelection_LT."Item No.",
                                                       WebshopItemSelection_LT."Variant Code",
                                                       TempWebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group",
                                                       WebshopPropertiesAssigned_LT."Customer Price Group")   // WebshopPropertiesAssigned_LT."Destination Code 1")
                then begin
                    Clear(SalesPriceCalcFunctions_LC);
                    CustomerPriceGroup_LT.Get(WebshopPropertiesAssigned_LT."Customer Price Group");   // WebshopPropertiesAssigned_LT."Destination Code 1");
                    ItemVariant_LT.Get(WebshopItemSelection_LT."Item No.", WebshopItemSelection_LT."Variant Code");
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT,
                                                          '',
                                                          ItemVariant_LT."Item No.",
                                                          ItemVariant_LT,
                                                           '',
                                                          CustomerPriceGroup_LT."BET FN Currency Code",
                                                           '',
                                                          WebshopPropertiesAssigned_LT."Customer Price Group",   // WebshopPropertiesAssigned_LT."Destination Code 1",
                                                          WorkDate());

                    TempWebshopDailySalesPrice_LTT.Init();
                    TempWebshopDailySalesPrice_LTT."Webshop Channel Code" := '';
                    TempWebshopDailySalesPrice_LTT."Item No." := ItemVariant_LT."Item No.";
                    TempWebshopDailySalesPrice_LTT."Item Variant" := ItemVariant_LT.Code;
                    TempWebshopDailySalesPrice_LTT."Sales Type" := TempWebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group";
                    TempWebshopDailySalesPrice_LTT."Sales Code" := WebshopPropertiesAssigned_LT."Customer Price Group";   // WebshopPropertiesAssigned_LT."Destination Code 1";
                    TempWebshopDailySalesPrice_LTT.Currency := CustomerPriceGroup_LT."BET FN Currency Code";
                    TempWebshopDailySalesPrice_LTT."Price Includes VAT" := CustomerPriceGroup_LT."Price Includes VAT"; //BEDAV SF 16.02.16
                    TempWebshopDailySalesPrice_LTT."Current Unit Price" := TempSalesLine_LTT."Unit Price";
                    TempWebshopDailySalesPrice_LTT."Current Label Price" := TempSalesLine_LTT."BET FN Label Price LCY";
                    TempWebshopDailySalesPrice_LTT.Insert();
                end;

                if not WebshopDailySalesPrice_LT.Get(WebshopItemSelection_LT."Webshop Channel Code",
                                                      WebshopItemSelection_LT."Item No.",
                                                      WebshopItemSelection_LT."Variant Code",
                                                      TempWebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group",
                                                      WebshopPropertiesAssigned_LT."Customer Price Group")   // WebshopPropertiesAssigned_LT."Destination Code 1")
                then begin
                    WebshopDailySalesPrice_LT.Init();
                    WebshopDailySalesPrice_LT.Validate("Webshop Channel Code", WebshopItemSelection_LT."Webshop Channel Code");
                    WebshopDailySalesPrice_LT.Validate("Item No.", WebshopItemSelection_LT."Item No.");
                    WebshopDailySalesPrice_LT.Validate("Item Variant", WebshopItemSelection_LT."Variant Code");
                    WebshopDailySalesPrice_LT.Validate("Sales Type", WebshopDailySalesPrice_LT."Sales Type"::"Customer Price Group");
                    WebshopDailySalesPrice_LT.Validate("Sales Code", WebshopPropertiesAssigned_LT."Customer Price Group");   //WebshopPropertiesAssigned_LT."Destination Code 1");
                    WebshopDailySalesPrice_LT."Item No. 2" := WebshopItemSelection_LT."Item No. 2";
                    WebshopDailySalesPrice_LT.Currency := TempWebshopDailySalesPrice_LTT.Currency;
                    WebshopDailySalesPrice_LT."Price Includes VAT" := TempWebshopDailySalesPrice_LTT."Price Includes VAT"; //BEDAV SF 16.02.16
                    WebshopDailySalesPrice_LT."Calculate Date" := CurrentDateTime();
                    WebshopDailySalesPrice_LT.Insert();
                end;

                WebshopDailySalesPrice_LT."Old Unit Price" := WebshopDailySalesPrice_LT."Current Unit Price";   // Bei Neuanlage leer
                WebshopDailySalesPrice_LT."Old Label Price" := WebshopDailySalesPrice_LT."Current Label Price";  // Bei Neuanlage leer

                WebshopDailySalesPrice_LT."Current Unit Price" := TempWebshopDailySalesPrice_LTT."Current Unit Price";
                WebshopDailySalesPrice_LT."Current Label Price" := TempWebshopDailySalesPrice_LTT."Current Label Price";
                WebshopDailySalesPrice_LT."Calculate Date" := CurrentDateTime();

                WebshopDailySalesPrice_LT.Modify();

                // Merken ob sich für eine Variante ein Preis geändert hat und wenn ja, für welchen Channel!
                if WebshopDailySalesPrice_LT."Current Unit Price" <> WebshopDailySalesPrice_LT."Old Unit Price" then
                    UpdatePrize_L := true;
            until WebshopPropertiesAssigned_LT.Next() = 0;

        exit(UpdatePrize_L);
    end;

    [Obsolete('Replaced by the new implementation (V16) of price calculation.', '19.08.2021 BE-Fashion 18.3')]
    procedure WebshopCalculateSingleItemV15(var Rec: Record "Sales Price")
    var
        Item_LT: Record Item;
        WebshopDailySalesPriceMgt_LC: Codeunit "BET FN WS Daily Sales Pr Mgt";
    begin
        // beterna OST 12.01.18
        if Rec.IsTemporary() or (Rec."Item No." = '') then
            exit;

        Clear(WebshopDailySalesPriceMgt_LC);

        if Item_LT.Get(Rec."Item No.") then
            WebshopDailySalesPriceMgt_LC.CalculateSingleItem(Item_LT);
    end;

    /// <summary>
    /// SKe 19.08.2021
    /// Trigger webshop ping when active sales price is modified.
    /// </summary>
    /// <param name="PriceListLine"></param>
    procedure WebshopCalculateSingleItemV16(PriceListLine: Record "Price List Line"; xPriceListLine: Record "Price List Line")
    var
        Item: Record Item;
        BETFNWSDailySalesPrMgt: Codeunit "BET FN WS Daily Sales Pr Mgt";
    begin
        if (PriceListLine."Asset Type" <> PriceListLine."Asset Type"::Item) or
            (PriceListLine."Asset No." = '') or
            (PriceListLine."Price Type" <> PriceListLine."Price Type"::Sale) or
            (PriceListLine.Status <> PriceListLine.Status::Active) then
            exit;

        Item.Get(PriceListLine."Asset No.");
        if not Item."BET FN WS Item" then
            exit;

        BETFNWSDailySalesPrMgt.CalculateSingleItem(Item);
    end;
}

