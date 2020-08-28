codeunit 5407548 "Webshop Daily Sales Price Mgt."
{
    // Fashion BE.Commerce
    // BEDAV SF 16.02.16 inkl. mwst


    trigger OnRun()
    begin
        CalculateBatch();
    end;

    [Scope('OnPrem')]
    procedure CalculateBatch()
    var
        Item_LT: Record Item;
        DialogMgt_LC: Codeunit "Dialog Mgt.";
        CalculateSalesPriceLbl: Label 'Calculate Sales Price for E-Commerce';
    begin
        Item_LT.Reset();
        Item_LT.SetRange("Webshop Item", true);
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

    [Scope('OnPrem')]
    procedure CalculateSingleItem(Item_PT: Record Item)
    var
        WebshopDailySalesPrice_LTT: Record "Webshop Daily Sales Price" temporary;
        WebshopItemSelection_LT: Record "Webshop Item Selection";
        WebshopChannel_LTT: Record "Webshop Channel" temporary;
        WebshopMgt_LC: Codeunit "Webshop Mgt.";
        PriceChanged_L: Boolean;
    begin

        if not Item_PT."Webshop Item" then
            exit;

        WebshopDailySalesPrice_LTT.Reset();
        WebshopDailySalesPrice_LTT.DeleteAll();

        WebshopChannel_LTT.Reset();
        WebshopChannel_LTT.DeleteAll();

        Clear(PriceChanged_L);

        WebshopItemSelection_LT.Reset();
        WebshopItemSelection_LT.SetRange("Source Type", Database::"Item Variant");
        WebshopItemSelection_LT.SetRange("Source Code 1", Item_PT."No.");
        WebshopItemSelection_LT.SetRange("Webshop Item", true);
        if WebshopItemSelection_LT.FindSet() then
            repeat
                if CalcItemVariantSelection(WebshopItemSelection_LT) then
                    if not WebshopChannel_LTT.Get(WebshopItemSelection_LT."Webshop Channel Code") then begin
                        WebshopChannel_LTT.Init();
                        WebshopChannel_LTT.Code := WebshopItemSelection_LT."Webshop Channel Code";
                        WebshopChannel_LTT.Insert();
                    end;
            until (WebshopItemSelection_LT.Next() = 0);

        // Update pro Channel auslösen
        WebshopChannel_LTT.Reset();
        if WebshopChannel_LTT.FindSet() then
            repeat
                Clear(WebshopMgt_LC);
                WebshopMgt_LC.SetUpdatePrice(Item_PT."No.", WebshopChannel_LTT.Code);
            until WebshopChannel_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CalcItemVariantSelection(WebshopItemSelection_PT: Record "Webshop Item Selection"): Boolean
    var
        WebshopItemSelection_LT: Record "Webshop Item Selection";
        WebshopPropertiesAssigned_LT: Record "Webshop Properties Assigned";
        WebshopDailySalesPrice_LT: Record "Webshop Daily Sales Price";
        WebshopDailySalesPrice_LTT: Record "Webshop Daily Sales Price" temporary;
        CustomerPriceGroup_LT: Record "Customer Price Group";
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LTT: Record "Sales Line" temporary;
        SalesPriceCalcFunctions_LC: Codeunit "Sales Price Calc. Functions";
        UpdatePrize_L: Boolean;
    begin
        WebshopItemSelection_LT.Get(WebshopItemSelection_PT."Webshop Channel Code",
                                    WebshopItemSelection_PT."Source Type",
                                    WebshopItemSelection_PT."Source Code 1",
                                    WebshopItemSelection_PT."Source Code 2",
                                    WebshopItemSelection_PT."Source Code 3");

        WebshopDailySalesPrice_LTT.Reset();
        WebshopDailySalesPrice_LTT.DeleteAll();

        Clear(UpdatePrize_L);

        // Preisgruppen werden nun an den Ländern pro Webshopkanal eingerichtet
        WebshopPropertiesAssigned_LT.Reset();
        WebshopPropertiesAssigned_LT.SetRange("Source Type", Database::"Webshop Channel");
        WebshopPropertiesAssigned_LT.SetRange("Source Code 1", WebshopItemSelection_LT."Webshop Channel Code");
        WebshopPropertiesAssigned_LT.SetRange("Destination Type", Database::"Country/Region");
        WebshopPropertiesAssigned_LT.SetFilter("Destination Code 1", '<>%1', '');
        WebshopPropertiesAssigned_LT.SetFilter("Customer Price Group", '<>%1', '');

        if WebshopPropertiesAssigned_LT.FindSet() then
            repeat
                //Preise pro Variante Preisgruppe merken (da die öfters vorkommen kann)
                if not WebshopDailySalesPrice_LTT.Get('',
                                                       WebshopItemSelection_LT."Item No.",
                                                       WebshopItemSelection_LT."Variant Code",
                                                       WebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group",
                                                       WebshopPropertiesAssigned_LT."Customer Price Group")   // WebshopPropertiesAssigned_LT."Destination Code 1")
                then begin
                    Clear(SalesPriceCalcFunctions_LC);
                    CustomerPriceGroup_LT.Get(WebshopPropertiesAssigned_LT."Customer Price Group");   // WebshopPropertiesAssigned_LT."Destination Code 1");
                    ItemVariant_LT.Get(WebshopItemSelection_LT."Item No.", WebshopItemSelection_LT."Variant Code");
                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLine_LTT,
                                                          '',
                                                          ItemVariant_LT."Item No.",
                                                          ItemVariant_LT,
                                                          CustomerPriceGroup_LT."Currency Code",
                                                           '',
                                                          WebshopPropertiesAssigned_LT."Customer Price Group",   // WebshopPropertiesAssigned_LT."Destination Code 1",
                                                          WorkDate());

                    WebshopDailySalesPrice_LTT.Init();
                    WebshopDailySalesPrice_LTT."Webshop Channel Code" := '';
                    WebshopDailySalesPrice_LTT."Item No." := ItemVariant_LT."Item No.";
                    WebshopDailySalesPrice_LTT."Item Variant" := ItemVariant_LT.Code;
                    WebshopDailySalesPrice_LTT."Sales Type" := WebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group";
                    WebshopDailySalesPrice_LTT."Sales Code" := WebshopPropertiesAssigned_LT."Customer Price Group";   // WebshopPropertiesAssigned_LT."Destination Code 1";
                    WebshopDailySalesPrice_LTT.Currency := CustomerPriceGroup_LT."Currency Code";
                    WebshopDailySalesPrice_LTT."Price Includes VAT" := CustomerPriceGroup_LT."Price Includes VAT"; //BEDAV SF 16.02.16
                    WebshopDailySalesPrice_LTT."Current Unit Price" := SalesLine_LTT."Unit Price";
                    WebshopDailySalesPrice_LTT."Current Label Price" := SalesLine_LTT."Label Price (LCY)";
                    WebshopDailySalesPrice_LTT.Insert();
                end;

                if not WebshopDailySalesPrice_LT.Get(WebshopItemSelection_LT."Webshop Channel Code",
                                                      WebshopItemSelection_LT."Item No.",
                                                      WebshopItemSelection_LT."Variant Code",
                                                      WebshopDailySalesPrice_LTT."Sales Type"::"Customer Price Group",
                                                      WebshopPropertiesAssigned_LT."Customer Price Group")   // WebshopPropertiesAssigned_LT."Destination Code 1")
                then begin
                    WebshopDailySalesPrice_LT.Init();
                    WebshopDailySalesPrice_LT.Validate("Webshop Channel Code", WebshopItemSelection_LT."Webshop Channel Code");
                    WebshopDailySalesPrice_LT.Validate("Item No.", WebshopItemSelection_LT."Item No.");
                    WebshopDailySalesPrice_LT.Validate("Item Variant", WebshopItemSelection_LT."Variant Code");
                    WebshopDailySalesPrice_LT.Validate("Sales Type", WebshopDailySalesPrice_LT."Sales Type"::"Customer Price Group");
                    WebshopDailySalesPrice_LT.Validate("Sales Code", WebshopPropertiesAssigned_LT."Customer Price Group");   //WebshopPropertiesAssigned_LT."Destination Code 1");
                    WebshopDailySalesPrice_LT."Item No. 2" := WebshopItemSelection_LT."Item No. 2";
                    WebshopDailySalesPrice_LT.Currency := WebshopDailySalesPrice_LTT.Currency;
                    WebshopDailySalesPrice_LT."Price Includes VAT" := WebshopDailySalesPrice_LTT."Price Includes VAT"; //BEDAV SF 16.02.16
                    WebshopDailySalesPrice_LT."Calculate Date" := CurrentDateTime();
                    WebshopDailySalesPrice_LT.Insert();
                end;

                WebshopDailySalesPrice_LT."Old Unit Price" := WebshopDailySalesPrice_LT."Current Unit Price";   // Bei Neuanlage leer
                WebshopDailySalesPrice_LT."Old Label Price" := WebshopDailySalesPrice_LT."Current Label Price";  // Bei Neuanlage leer

                WebshopDailySalesPrice_LT."Current Unit Price" := WebshopDailySalesPrice_LTT."Current Unit Price";
                WebshopDailySalesPrice_LT."Current Label Price" := WebshopDailySalesPrice_LTT."Current Label Price";
                WebshopDailySalesPrice_LT."Calculate Date" := CurrentDateTime();

                WebshopDailySalesPrice_LT.Modify();

                // Merken ob sich für eine Variante ein Preis geändert hat und wenn ja, für welchen Channel!
                if WebshopDailySalesPrice_LT."Current Unit Price" <> WebshopDailySalesPrice_LT."Old Unit Price" then
                    UpdatePrize_L := true;
            until WebshopPropertiesAssigned_LT.Next() = 0;

        exit(UpdatePrize_L);
    end;

    procedure WebshopCalculateSingleItem(var Rec: Record "Sales Price")
    var
        Item_LT: Record Item;
        WebshopDailySalesPriceMgt_LC: Codeunit "Webshop Daily Sales Price Mgt.";
    begin
        // beterna OST 12.01.18
        if Rec.IsTemporary() or (Rec."Item No." = '') then
            exit;

        Clear(WebshopDailySalesPriceMgt_LC);

        if Item_LT.Get(Rec."Item No.") then
            WebshopDailySalesPriceMgt_LC.CalculateSingleItem(Item_LT);
    end;
}

